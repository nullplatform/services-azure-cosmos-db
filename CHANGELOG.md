# Changelog

## [0.3.4](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.3.3...v0.3.4) (2026-12-11)


### Bug Fixes

* let an allContainers link be unlinked ([#26](https://github.com/nullplatform/services-azure-cosmos-db/issues/26)) ([cc2e088](https://github.com/nullplatform/services-azure-cosmos-db/commit/cc2e08855df804702aef21cb55ddb3c177b20439))

## [0.3.3](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.3.2...v0.3.3) (2026-12-11)


### Bug Fixes

* apply the permissions again when a link is updated ([#23](https://github.com/nullplatform/services-azure-cosmos-db/issues/23)) ([b72c562](https://github.com/nullplatform/services-azure-cosmos-db/commit/b72c5621beed937918f541479710cc5c3fd0c769))
* reconfigure the backend on every tofu init ([#25](https://github.com/nullplatform/services-azure-cosmos-db/issues/25)) ([666f66c](https://github.com/nullplatform/services-azure-cosmos-db/commit/666f66c7d8989e1bc67eba76cad505a5f0f6c284))

## [0.3.2](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.3.1...v0.3.2) (2026-12-11)


### Bug Fixes

* stop echoing the link form fields in the link results ([#21](https://github.com/nullplatform/services-azure-cosmos-db/issues/21)) ([ab02ba9](https://github.com/nullplatform/services-azure-cosmos-db/commit/ab02ba9ddfe509009ac2e905b6532151b2f0caa1))

## [0.3.1](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.3.0...v0.3.1) (2026-12-11)


### Bug Fixes

* use snake_case keys for the containers attribute ([#19](https://github.com/nullplatform/services-azure-cosmos-db/issues/19)) ([87de5cb](https://github.com/nullplatform/services-azure-cosmos-db/commit/87de5cb9fdeb98da5cc4be8e28935c210be6b055))

## [0.3.0](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.2.1...v0.3.0) (2026-12-11)


### Features

* grant link roles to the app's identity per environment ([#17](https://github.com/nullplatform/services-azure-cosmos-db/issues/17)) ([95a6002](https://github.com/nullplatform/services-azure-cosmos-db/commit/95a6002a158ac5201690cc71b2751d5d64294c80))

## [0.2.1](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.2.0...v0.2.1) (2026-12-09)


### Bug Fixes

* **deps:** update dependency opentofu/opentofu to v1.13.11 ([#15](https://github.com/nullplatform/services-azure-cosmos-db/issues/15)) ([abaab70](https://github.com/nullplatform/services-azure-cosmos-db/commit/abaab702f7bb6d470098a5953340eda773c3b0f0))

## [0.2.0](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.1.2...v0.2.0) (2026-11-24)


### Features

* **package:** publish the service as a global package ([14d18be](https://github.com/nullplatform/services-azure-cosmos-db/commit/14d18bef4c637650985e71b18bdbf3e2ad525004))
* **package:** publish the service as a global package ([c38bcfa](https://github.com/nullplatform/services-azure-cosmos-db/commit/c38bcfaf7f45796a1790003a93e29107cc2ec6fa))

## [0.1.2](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.1.1...v0.1.2) (2026-11-16)


### Bug Fixes

* **deps:** update dependency opentofu/opentofu to v1.13.9 ([#11](https://github.com/nullplatform/services-azure-cosmos-db/issues/11)) ([3874dbf](https://github.com/nullplatform/services-azure-cosmos-db/commit/3874dbf3972482a55899337ad8786ba35469f415))

## [0.1.1](https://github.com/nullplatform/services-azure-cosmos-db/compare/v0.1.0...v0.1.1) (2026-10-02)


### Bug Fixes

* **deps:** bump actions/checkout from 4 to 7 ([#8](https://github.com/nullplatform/services-azure-cosmos-db/issues/8)) ([c7090c2](https://github.com/nullplatform/services-azure-cosmos-db/commit/c7090c2d7a97e53b8f6c55ab94f8eb3a0ef5d3b3))

## [0.1.0](https://github.com/nullplatform/services-azure-cosmos-db/compare/0.0.1...v0.1.0) (2026-09-18)


### Features

* import azure-cosmos-db service (decoupled from nullplatform/services) ([#1](https://github.com/nullplatform/services-azure-cosmos-db/issues/1)) ([1a8d357](https://github.com/nullplatform/services-azure-cosmos-db/commit/1a8d357c44dcafb9cb38c08158bfd3e89093a5e7))


### Bug Fixes

* **ci:** auto-merge the release PR from workflow_run; Dependabot commits as fix(deps) ([f5a02c8](https://github.com/nullplatform/services-azure-cosmos-db/commit/f5a02c8d6bbacaa1096d869856f9e8b8b145e1fe))
* log the tofu command without enabling xtrace ([bf6d341](https://github.com/nullplatform/services-azure-cosmos-db/commit/bf6d34165b06df0f47b99aa7fe95157d8563db5c))
* redact the subscription id from the permissions tfvars dump ([01db4ad](https://github.com/nullplatform/services-azure-cosmos-db/commit/01db4ada14d3b7785c1f77c6f3674f5553d6acb9))
* stop writing Azure credentials to the action log ([e87770d](https://github.com/nullplatform/services-azure-cosmos-db/commit/e87770d28d11c1cb87ed11fa978cdc30c7de2fbb))
* stop writing Azure credentials to the action log ([412ebca](https://github.com/nullplatform/services-azure-cosmos-db/commit/412ebcac842c9be73174c014db27ef037d777420))
