# Changelog

## [1.11.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.10.0...v1.11.0) (2026-12-02)


### Features

* bundle dart_code_linter and dependency_validator in solvro_config ([#52](https://github.com/Solvro/lib-mobile-solvro-config/issues/52)) ([4e7bd37](https://github.com/Solvro/lib-mobile-solvro-config/commit/4e7bd376fe3041c063efb1a805bd258c7ba6bc77))

## 1.11.0

### Features

* bundle `dart_code_linter` and `dependency_validator`, so apps don't need to add them
* add `solvro_config metrics`, which forwards to `dart_code_linter` and excludes generated code from the `check-*` commands
* add `metrics.yaml` (included by `app.yaml` and `package.yaml`) with metric thresholds and generated-code excludes
* `solvro_config install` writes `dart_dependency_validator.yaml` to the package and every pub workspace member
* generated Flutter CI checks unused files, unused code, unnecessary nullable parameters and dependencies after `build_runner`

## [1.10.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.9.0...v1.10.0) (2026-12-01)


### Features

* support analyzer 13-14 so analysis server plugins load on Dart 3.14 ([#51](https://github.com/Solvro/lib-mobile-solvro-config/issues/51)) ([75b944a](https://github.com/Solvro/lib-mobile-solvro-config/commit/75b944abfe78e97e7c801bf1de656dbe1c486bac))


### Bug Fixes

* **ci:** remove deprecated --delete-conflicting-outputs flag ([#47](https://github.com/Solvro/lib-mobile-solvro-config/issues/47)) ([9064a4d](https://github.com/Solvro/lib-mobile-solvro-config/commit/9064a4d81acf4db363528885bd354425fe9f0317))

## [1.9.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.8.0...v1.9.0) (2026-07-05)


### Features

* allow configuring widgets that own haptic feedback ([ab45180](https://github.com/Solvro/lib-mobile-solvro-config/commit/ab45180056b4efb870b621e8c9aa76f62380558f))


### Bug Fixes

* bump some versions ([bb36f45](https://github.com/Solvro/lib-mobile-solvro-config/commit/bb36f4513c7ce3b192db94e59724fa84e8aa6f2b))

## [1.8.4-dev](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.8.3-dev...v1.8.4-dev) (2026-06-07)

### Features

* add `avoid_haptic_feedback_in_haptic_owning_widget` lint rule

## [1.8.3-dev](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.8.2-dev.2...v1.8.3-dev) (2026-06-07)


### Features

* allow configuring widgets that own haptic feedback

## [1.8.2-dev.2](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.8.2-dev.1...v1.8.2-dev.2) (2026-06-07)


### Features

* allow configuring custom haptic wrappers

## [1.8.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.7.0...v1.8.0) (2026-06-06)


### Features

* support analyzer 12 ([8356322](https://github.com/Solvro/lib-mobile-solvro-config/commit/83563229294ab0936f2cf8711345c15e61db91ed))

## [1.7.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.6.4...v1.7.0) (2026-06-06)


### Features

* drop some weird behaving rules ([c833721](https://github.com/Solvro/lib-mobile-solvro-config/commit/c83372130e57b2766246a4176ef304c0bea8d9ad))

## [1.6.4](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.6.3...v1.6.4) (2026-06-06)


### Bug Fixes

* build build number ([dd355ae](https://github.com/Solvro/lib-mobile-solvro-config/commit/dd355aef7d66a854d716537fcaa36f3330bd1194))
* build build number ([fbb2556](https://github.com/Solvro/lib-mobile-solvro-config/commit/fbb25565d15fc4b5e189b03e06a160308fcaadfe))
* build build number ([191d95a](https://github.com/Solvro/lib-mobile-solvro-config/commit/191d95a471c2935db18a111b21be4f1ba99c61b5))

## [1.6.3](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.6.2...v1.6.3) (2026-06-06)


### Bug Fixes

* build build number ([f0a28b3](https://github.com/Solvro/lib-mobile-solvro-config/commit/f0a28b398fbc043732574ee818d0ad594b78a74d))

## [1.6.2](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.6.1...v1.6.2) (2026-06-06)


### Bug Fixes

* correct constructor parameter assignment in UpdateCommand ([ee7136a](https://github.com/Solvro/lib-mobile-solvro-config/commit/ee7136ab02cde127e5fa4ba986eb4d54cb2a0cb4))

## [1.6.1](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.6.0...v1.6.1) (2026-06-06)


### Bug Fixes

* update SDK version constraint to allow compatibility with Dart 3.11.0 ([989a38d](https://github.com/Solvro/lib-mobile-solvro-config/commit/989a38d9ee76553d289c3e23a25ce71058d3a61f))

## [1.6.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.5.0...v1.6.0) (2026-06-06)


### Features

* drop flutter as dependency ([ad0dd33](https://github.com/Solvro/lib-mobile-solvro-config/commit/ad0dd334ea0bfe6de2a31d026c80990370191e2a))


### Bug Fixes

* **deps:** allow lower flutter version ([81563a9](https://github.com/Solvro/lib-mobile-solvro-config/commit/81563a98bb7953d89af86a84b4038de785347476))

## [1.5.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.3.0...v1.5.0) (2026-06-06)


### Features

* migrate bunch of linters to dart analyzer plugins ([4a8a390](https://github.com/Solvro/lib-mobile-solvro-config/commit/4a8a390e51a838d1d7ec2a14e7a1d63a38785e86))

## [1.3.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.2.0...v1.3.0) (2025-12-26)


### Features

* bump some versions ([4b9942e](https://github.com/Solvro/lib-mobile-solvro-config/commit/4b9942e6112d580021024e455abebcae870a1d08))

## [1.2.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.1.1...v1.2.0) (2025-10-23)


### Features

* bump some dependencies ([#24](https://github.com/Solvro/lib-mobile-solvro-config/issues/24)) ([d77b3db](https://github.com/Solvro/lib-mobile-solvro-config/commit/d77b3db1cb10fb4f570a38847031d4200e455984))

## [1.1.1](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.1.0...v1.1.1) (2025-10-01)


### Bug Fixes

* pin flutter version ([#21](https://github.com/Solvro/lib-mobile-solvro-config/issues/21)) ([fbdc70e](https://github.com/Solvro/lib-mobile-solvro-config/commit/fbdc70e26eee4d36a7b97ac38470873e83be2449))

## [1.1.0](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.0.1...v1.1.0) (2025-10-01)


### Features

* bump some lint dependencies ([#18](https://github.com/Solvro/lib-mobile-solvro-config/issues/18)) ([b6565f6](https://github.com/Solvro/lib-mobile-solvro-config/commit/b6565f6dc774982edc460888e6643a6d35f9e52b))

## [1.0.1](https://github.com/Solvro/lib-mobile-solvro-config/compare/v1.0.0...v1.0.1) (2025-03-02)


### Bug Fixes

* **ci:** codepush condition ([44e84c9](https://github.com/Solvro/lib-mobile-solvro-config/commit/44e84c955445804ddb9ba1a309a40d031aa0c958))
* **ci:** cspell new word ([d05e463](https://github.com/Solvro/lib-mobile-solvro-config/commit/d05e4630f637452e673df1250746de6e5b8f78ee))
* **ci:** pr title check bug ([c83cc8e](https://github.com/Solvro/lib-mobile-solvro-config/commit/c83cc8ea1b14bf68dc609107346eb9da255de745))

## 1.0.0 (2025-03-02)


### Features

* add basic solvro setup ([73556a8](https://github.com/Solvro/lib-mobile-solvro-config/commit/73556a820d667e7510acb44f1f0b36293259ddb7))
* add cognitive complexity lint and update default lints ([7ed32d2](https://github.com/Solvro/lib-mobile-solvro-config/commit/7ed32d2e0dc6ca8486da06057fd81e05b68cf8fd))
* add commit lint ([de531e8](https://github.com/Solvro/lib-mobile-solvro-config/commit/de531e859d40fe92f96cdcec101fcec41a7afac2))
* add dart package template ([0b1cb55](https://github.com/Solvro/lib-mobile-solvro-config/commit/0b1cb559a1aa1b3a586c7cffd026c26c94c4410f))
* add derry ([e2842f6](https://github.com/Solvro/lib-mobile-solvro-config/commit/e2842f6f1a3819d4d35b2cf31485758ca148a55f))
* add flutter_hooks_lint ([53ef45f](https://github.com/Solvro/lib-mobile-solvro-config/commit/53ef45f18112fb2bdddb4b6173ee4acff252944a))
* add install solvro command ([9ea1e19](https://github.com/Solvro/lib-mobile-solvro-config/commit/9ea1e1957d571062b3a81bc1004d700894ee9db5))
* add lint staged ([87f16f7](https://github.com/Solvro/lib-mobile-solvro-config/commit/87f16f7f9f4a5299db19b0b50787c8ec222da9e1))
* add riverpod_lint ([31b0937](https://github.com/Solvro/lib-mobile-solvro-config/commit/31b09370bcbbb1fab722582cdacbfcd28b3b3643))
* add some custom linters ([226c659](https://github.com/Solvro/lib-mobile-solvro-config/commit/226c659530ad2c09870d3990920dddee7273ea5b))
* **ci:** add CI templates ([e46d1a8](https://github.com/Solvro/lib-mobile-solvro-config/commit/e46d1a89b5082d012703ec88e411314e2088731f))
* **ci:** add cspell ([0f28e23](https://github.com/Solvro/lib-mobile-solvro-config/commit/0f28e236ead02bdfb3af0ba243358cd18cf390ac))
* **ci:** add dependabot ([1d7354a](https://github.com/Solvro/lib-mobile-solvro-config/commit/1d7354ae3b65d1b5a71b7d1e8a8774164c61f327))
* **ci:** add example.env ([3c30ddf](https://github.com/Solvro/lib-mobile-solvro-config/commit/3c30ddf80823d0587564734c85fba9a679473192))
* **ci:** add few CIs templates ([1459fd3](https://github.com/Solvro/lib-mobile-solvro-config/commit/1459fd3486585a7780347307c6c057643a4a62f9))
* **ci:** add more advanced release please ([f11dd42](https://github.com/Solvro/lib-mobile-solvro-config/commit/f11dd4212d04c0fe5ff9a01617b7434c4cfc3138))
* **ci:** add pub dev CD ([716972d](https://github.com/Solvro/lib-mobile-solvro-config/commit/716972dbf5b0f895a62a99639db523f38f827470))
* **cli:** add flutter ci installation ([5257c45](https://github.com/Solvro/lib-mobile-solvro-config/commit/5257c4540d77bef3574fd82e940379622a282599))
* **commitlint:** do not install if it is already installed ([99f7e5c](https://github.com/Solvro/lib-mobile-solvro-config/commit/99f7e5ccdb7650d95485586ccd09d034af855e0d))
* enable more strict lang options ([a42f8f3](https://github.com/Solvro/lib-mobile-solvro-config/commit/a42f8f39d7c21198064398721c908bc8ef33ff2a))
* **lint-staged:** add lint staged to installing cli ([f86423c](https://github.com/Solvro/lib-mobile-solvro-config/commit/f86423c7ccf1f6c85a126d8dce38a6d784ad68c6))


### Bug Fixes

* add riverpod to cspell ([c7b17ed](https://github.com/Solvro/lib-mobile-solvro-config/commit/c7b17eda5b130741d01af74de28700019c3cbb61))
* **ci:** add flutter install and remove cspell ([2335342](https://github.com/Solvro/lib-mobile-solvro-config/commit/2335342ea8bb69daeb85ee437c7ddc7e376198c9))
* **ci:** cspell misplacement ([fc5939a](https://github.com/Solvro/lib-mobile-solvro-config/commit/fc5939ae07c4a1d8027eee9274e797dcc00e41a0))
* **ci:** typos; bump to 0.0.7 ([20e5c11](https://github.com/Solvro/lib-mobile-solvro-config/commit/20e5c1195f23616d9c1f6954f8008599126af261))
* **cli:** example env logging ([7c9e1ea](https://github.com/Solvro/lib-mobile-solvro-config/commit/7c9e1ea0914d55bb5ee94261f3912cf1cd421b91))
* **cli:** version tag ([517ab2b](https://github.com/Solvro/lib-mobile-solvro-config/commit/517ab2bccd67a1c2fe566b69d8f12e10b4250538))
* **cli:** yaml installation ([c3d5275](https://github.com/Solvro/lib-mobile-solvro-config/commit/c3d5275794164d32411f0ce8c105718a5c5e4c8b))
* enable our linter ([a1d14cc](https://github.com/Solvro/lib-mobile-solvro-config/commit/a1d14ccf65d2bb602fe29943273b54eb380a381a))
* file extension typo ([db8344c](https://github.com/Solvro/lib-mobile-solvro-config/commit/db8344cc12e2adaba04e89ac2e7b0a0b34032482))
* linter reset ([9f26fd7](https://github.com/Solvro/lib-mobile-solvro-config/commit/9f26fd78bfdd4f03cf3e4509626d73c9b60c2ae5))
* loosen versions ([ac8ca41](https://github.com/Solvro/lib-mobile-solvro-config/commit/ac8ca41765194444906771f7c88806f1eb93efdc))
* missing semicolons ([2a5add8](https://github.com/Solvro/lib-mobile-solvro-config/commit/2a5add84eb2a4f8a5200f80567c877c8afbaef4a))
* try to fix yaml parsing ([493ea3a](https://github.com/Solvro/lib-mobile-solvro-config/commit/493ea3a7e9a1d2a970428d8c076482b05a4df0ed))
* typo ([5ecec21](https://github.com/Solvro/lib-mobile-solvro-config/commit/5ecec21dee6c3223de3724cf411fc3f532c3a65e))
