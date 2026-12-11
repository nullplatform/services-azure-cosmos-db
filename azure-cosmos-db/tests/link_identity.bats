#!/usr/bin/env bats
# Unit tests for the link's identity resolution and access-level mapping.
# No Azure: ensure_app_identity is not exercised here.

setup() {
  export SERVICE_PATH="$BATS_TEST_DIRNAME/.."
  export LINK_ID="l-1"
  export SERVICE_ACTION_TYPE="create"
  unset COSMOS_IDENTITY_DIMENSION
  # np is only called when the link carries just a scope id.
  NP_STUB_DIR="$(mktemp -d)"
  cat > "$NP_STUB_DIR/np" <<'STUB'
#!/bin/bash
echo '{"id":42,"dimensions":{"environment":"Staging"}}'
STUB
  chmod +x "$NP_STUB_DIR/np"
  export PATH="$NP_STUB_DIR:$PATH"
}

resolve() {
  bash -c 'source "$SERVICE_PATH/scripts/azure/resolve_link_identity" >/dev/null && echo "name=$IDENTITY_NAME app=$APPLICATION_ID env=$LINK_ENVIRONMENT"'
}

@test "link to dimensions: np-<application id>-<environment>" {
  export CONTEXT='{"link":{"id":"l-1","entity_nrn":"organization=1:account=2:namespace=3:application=123","dimensions":{"environment":"development"}}}'
  run resolve
  [ "$status" -eq 0 ]
  [ "$output" = "name=np-123-development app=123 env=development" ]
}

@test "the environment is lowercased, never rewritten" {
  export CONTEXT='{"link":{"id":"l-1","entity_nrn":"organization=1:account=2:namespace=3:application=123","dimensions":{"environment":"Production"}}}'
  run resolve
  [ "$output" = "name=np-123-production app=123 env=production" ]
}

@test "a value that is not a DNS-1123 label fails" {
  export CONTEXT='{"link":{"id":"l-1","entity_nrn":"organization=1:account=2:namespace=3:application=123","dimensions":{"environment":"dev env"}}}'
  run resolve
  [ "$status" -ne 0 ]
  [[ "$output" == *"not a valid name"* ]]
}

@test "a name over 63 characters fails" {
  long=$(printf 'a%.0s' $(seq 1 60))
  export CONTEXT="{\"link\":{\"id\":\"l-1\",\"entity_nrn\":\"organization=1:account=2:namespace=3:application=123\",\"dimensions\":{\"environment\":\"$long\"}}}"
  run resolve
  [ "$status" -ne 0 ]
  [[ "$output" == *"exceeds 63"* ]]
}

@test "link to a scope without dimensions in the notification reads the scope" {
  export CONTEXT='{"link":{"id":"l-1","entity_nrn":"organization=1:account=2:namespace=3:application=123","scope":{"id":42}}}'
  run resolve
  [ "$status" -eq 0 ]
  [ "$output" = "name=np-123-staging app=123 env=staging" ]
}

@test "identity_dimension from the environment" {
  export COSMOS_IDENTITY_DIMENSION=country
  export CONTEXT='{"link":{"id":"l-1","entity_nrn":"organization=1:account=2:namespace=3:application=123","dimensions":{"environment":"development","country":"ar"}}}'
  run resolve
  [ "$output" = "name=np-123-ar app=123 env=ar" ]
}

@test "no environment dimension fails with a hint" {
  export CONTEXT='{"link":{"id":"l-1","entity_nrn":"organization=1:account=2:namespace=3:application=123","dimensions":{}}}'
  run resolve
  [ "$status" -ne 0 ]
  [[ "$output" == *"has no 'environment' dimension"* ]]
}

@test "an unlink resolves nothing" {
  export SERVICE_ACTION_TYPE=delete
  export CONTEXT='{"link":{"id":"l-1"}}'
  run resolve
  [ "$status" -eq 0 ]
  [ "$output" = "name= app= env=" ]
}

permissions() {
  export LINK_ALL_CONTAINERS=false RESOURCE_GROUP=rg ACCOUNT_NAME=acc DATABASE_NAME=db SUBSCRIPTION_ID=sub SERVICE_ID=s-1 OUTPUT_DIR="$(mktemp -d)"
  export IDENTITY_NAME=np-123-development IDENTITY_PRINCIPAL_ID=p-1 IDENTITY_CLIENT_ID=c-1
  unset AZURE_TFSTATE_STORAGE_ACCOUNT AZURE_TFSTATE_CONTAINER
  bash -c 'source "$SERVICE_PATH/scripts/azure/build_permissions_context" >/dev/null && echo "$TOFU_VARIABLES" | jq -c "{permissions, principal_id}"'
}

@test "accessLevel read/write and read map to the role keys" {
  export LINK_SELECTED_CONTAINERS='[{"container":"orders","accessLevel":"read/write"},{"container":"audit","access_level":"read"}]'
  run permissions
  [ "$status" -eq 0 ]
  [ "$output" = '{"permissions":[{"container":"orders","access_level":"readwrite"},{"container":"audit","access_level":"read"}],"principal_id":"p-1"}' ]
}

@test "no accessLevel means read/write" {
  export LINK_SELECTED_CONTAINERS='[{"container":"orders"}]'
  run permissions
  [ "$output" = '{"permissions":[{"container":"orders","access_level":"readwrite"}],"principal_id":"p-1"}' ]
}

@test "accessLevel write is refused: Cosmos has no write-only role" {
  export LINK_SELECTED_CONTAINERS='[{"container":"orders","accessLevel":"write"}]'
  run permissions
  [ "$status" -ne 0 ]
  [[ "$output" == *"invalid accessLevel"* ]]
}

@test "an unlink declares no assignment, even for an allContainers link" {
  export SERVICE_ACTION_TYPE=delete LINK_SELECTED_CONTAINERS='[]'
  export LINK_ALL_CONTAINERS=true RESOURCE_GROUP=rg ACCOUNT_NAME=acc DATABASE_NAME=db SUBSCRIPTION_ID=sub SERVICE_ID=s-1 OUTPUT_DIR="$(mktemp -d)"
  unset IDENTITY_NAME IDENTITY_PRINCIPAL_ID IDENTITY_CLIENT_ID AZURE_TFSTATE_STORAGE_ACCOUNT AZURE_TFSTATE_CONTAINER
  run bash -c 'source "$SERVICE_PATH/scripts/azure/build_permissions_context" >/dev/null && echo "$TOFU_VARIABLES" | jq -c "{all_containers, permissions, principal_id}"'
  [ "$status" -eq 0 ]
  [ "$output" = '{"all_containers":false,"permissions":[],"principal_id":""}' ]
}
