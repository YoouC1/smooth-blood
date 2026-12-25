## schema

HistoricalSourceGraph

## authority

historical-reference

## root_alias

$REFERENCE_ROOT

## root_sha256

99613422e0eda7a046985b11eeb1accfc6e93410b33235196c503aaada6b0e08

## inventory_state

partial

## entries

| path                               | classifications              | limitations | kind      | language | sha256                                                           | size    | content_state | tree_state |
|------------------------------------|------------------------------|-------------|-----------|----------|------------------------------------------------------------------|---------|---------------|---|
| .gitattributes                     | \["config"\]                 | \[\]        | file      | null     | 985a5d5270405b7bce3a54d9f0491f1bc82cc298081e3882f5a8fece599278c9 | 32      | hashed        |   |
| .github                            | \["config"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| .github/workflows                  | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| .github/workflows/ci.yml           | \["config"\]                 | \[\]        | file      | YAML     | b128c7309b36adb6cd6450d9c83f555102dbc34f21677ef750f1de9d1b8fd085 | 1153    | hashed        |   |
| .github/workflows/release.yml      | \["config"\]                 | \[\]        | file      | YAML     | 8f1d5982a84cb2821847bffb841562fb49d388a3c21ca5e3e109276ec3f7952b | 1095    | hashed        |   |
| .gitignore                         | \["config"\]                 | \[\]        | file      | null     | 00731f317a5b2bc1c0544376256c112d6314ceebb27c7f1498a4258f837c0025 | 21      | hashed        |   |
| CHANGELOG.md                       | \["documentation"\]          | \[\]        | file      | Markdown | 2d71562d15dadc27de5c203391088b3497a3efd8091cbf0bc378056cd87ce55b | 2292    | hashed        |   |
| CONTRIBUTING.md                    | \["documentation"\]          | \[\]        | file      | Markdown | 4249c0244754c70fdf7b13cb160ae39adcbf94619ddaf6262d639bd327a95473 | 2490    | hashed        |   |
| Cargo.lock                         | \["generated","manifest"\]   | \[\]        | file      | null     | 3b560043bf57d8305bc78ca56d3ceb4ba824c0a9d3b2758ea5ef351d0ed469b2 | 9986    | hashed        |   |
| Cargo.toml                         | \["manifest"\]               | \[\]        | file      | TOML     | e59b1c1d8da0ed2df2b26e0b56be28946907ab34c0e4e05a8bfc0217171ed2c0 | 3402    | hashed        |   |
| LICENSE                            | \["documentation"\]          | \[\]        | file      | null     | 3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986 | 35149   | hashed        |   |
| README.md                          | \["documentation"\]          | \[\]        | file      | Markdown | 70afdb1d33ef93b6aa269858eeffb996ea125aeaf8bd359f4e765ae764db2665 | 11359   | hashed        |   |
| crates                             | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/compose                     | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/compose/Cargo.toml          | \["manifest"\]               | \[\]        | file      | TOML     | 1abe4d321f40f16343020c24b5fac0b953da22262f5351ed7574811ab6f3f658 | 411     | hashed        |   |
| crates/compose/LICENSE-APACHE      | \["unknown"\]                | \[\]        | file      | null     | cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30 | 11358   | hashed        |   |
| crates/compose/LICENSE-MIT         | \["unknown"\]                | \[\]        | file      | null     | 39fb5d610502c37f62b3ccc41ea262e9ef28e7a478b3c2a6bac78b8ded1036b6 | 1076    | hashed        |   |
| crates/compose/src                 | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/compose/src/effect.rs       | \["source"\]                 | \[\]        | file      | Rust     | 4058614615e841374100130acb06fea9de765bb116d69d5dfbdd5fd49c3d4e4d | 2357    | hashed        |   |
| crates/compose/src/gfx.rs          | \["source"\]                 | \[\]        | file      | Rust     | c32b3a07ec951332a929dc2f027e619fbab65da5c6f049ef0513a22a6fdeb0a6 | 8379    | hashed        |   |
| crates/compose/src/glass.rs        | \["source"\]                 | \[\]        | file      | Rust     | b40f158d05e8a7b288f959564e44a0b5ea69b0bf93a6bf62b541fcbff1ae0ba6 | 20937   | hashed        |   |
| crates/compose/src/lib.rs          | \["source"\]                 | \[\]        | file      | Rust     | 3e64c8eebce956d407ff8ca0a87e65376ccd697b56ceb33514039fee870bbc6c | 445     | hashed        |   |
| crates/compose/src/painter.rs      | \["source"\]                 | \[\]        | file      | Rust     | 051c62e45b4d05f94aa92c05dcb1c0dcedb85fba53484341dc7e07519bbd0ef0 | 20029   | hashed        |   |
| crates/compose/src/parts.rs        | \["source"\]                 | \[\]        | file      | Rust     | 99906fe69a881d7b8c75620ff78c0db9818d120684c1c4cc8c8b2e2683c22017 | 12630   | hashed        |   |
| crates/compose/src/play.rs         | \["source"\]                 | \[\]        | file      | Rust     | 625d3280b8bcea30eafa397570007547492c9d8fa142263a39e8f329a0bf7fb0 | 11569   | hashed        |   |
| crates/compose/src/thumbs.rs       | \["source"\]                 | \[\]        | file      | Rust     | de16accec3579a70a262244465f7482b8b6939902919dbed6bdd7277527e5288 | 7605    | hashed        |   |
| crates/core                        | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/core/Cargo.toml             | \["manifest"\]               | \[\]        | file      | TOML     | 784a1d6abbe7606754c0df924eac32b713aa6378cc58d9fc56b824a794fde840 | 366     | hashed        |   |
| crates/core/src                    | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/core/src/agents.rs          | \["source"\]                 | \[\]        | file      | Rust     | f05aec2062da6c61eab8d02eac4cd02a241dfa612d651772c50e8da8c738393b | 7396    | hashed        |   |
| crates/core/src/calc.rs            | \["source"\]                 | \[\]        | file      | Rust     | 96ea6149d3fd7e25898c2c81bc634e14a6862ff1575e8a60aef3d4e10f873927 | 4505    | hashed        |   |
| crates/core/src/codes.rs           | \["source"\]                 | \[\]        | file      | Rust     | 2d85cd85f30374ea1709d3dc6581ab06ed6b4b58139ccfedb3da7f41736bef35 | 3413    | hashed        |   |
| crates/core/src/config.rs          | \["source"\]                 | \[\]        | file      | Rust     | 2a2f07d2c26881091878eb9c54a0bb3ee55c3ed11b604b7c53435ec714ff30d0 | 14264   | hashed        |   |
| crates/core/src/date.rs            | \["source"\]                 | \[\]        | file      | Rust     | 663428eb1a1e91d3c8c8dabd42912ab71700d452d8342883278f86c442e87cc0 | 5319    | hashed        |   |
| crates/core/src/edit.rs            | \["source"\]                 | \[\]        | file      | Rust     | caa16301dc1bb754b5211f41f59dc2c2a5bcccf4375770551e7885f5ace43617 | 4833    | hashed        |   |
| crates/core/src/feeds.rs           | \["source"\]                 | \[\]        | file      | Rust     | d10ca20ac2dae3464f508936d10b0711aaf6495b62880791f023ccabd6b6bfb4 | 6341    | hashed        |   |
| crates/core/src/i18n.rs            | \["source"\]                 | \[\]        | file      | Rust     | 403614e5e65a7c5c6b1e87d34c546fb9e8720a116e6586658b11a6cb08d4a3f4 | 3849    | hashed        |   |
| crates/core/src/ics.rs             | \["source"\]                 | \[\]        | file      | Rust     | 29942fb144fc0c9f5dcd191428c758e36719b1c9dcf3e4627f319a9710d959c5 | 9975    | hashed        |   |
| crates/core/src/layout.rs          | \["source"\]                 | \[\]        | file      | Rust     | 4f0f71a165f330dac12879f073b563bf821cfc4cd8d9aafff1e7b00a01ea8b57 | 5960    | hashed        |   |
| crates/core/src/lib.rs             | \["source"\]                 | \[\]        | file      | Rust     | 64bb01e20eb4698941e00c648d88557beedc6159d82f98fa98ada79f88192963 | 499     | hashed        |   |
| crates/core/src/pl.txt             | \["documentation","source"\] | \[\]        | file      | Text     | 4f5e916549bf28bde39867c535594658cfafc32cc487380360a631e7386485e2 | 20361   | hashed        |   |
| crates/core/src/quickadd.rs        | \["source"\]                 | \[\]        | file      | Rust     | 50905c04e7ade0dc1283829befd0c010ad16d03aa5dc066b1ff4067583c71c70 | 6091    | hashed        |   |
| crates/core/src/release.rs         | \["source"\]                 | \[\]        | file      | Rust     | 782ae32ac55eda11b1b7d18988fadb5c182927608fb71c6bf034ef9220cdf3ce | 9053    | hashed        |   |
| crates/core/src/removal.rs         | \["source"\]                 | \[\]        | file      | Rust     | 9551c6a3336edacd4f7b8489b3146c3dfe603a8349110295b1d9051fbda829e4 | 11299   | hashed        |   |
| crates/core/src/search.rs          | \["source"\]                 | \[\]        | file      | Rust     | a8b0ee40957a42421eb82e02a5f017f26083ef784cc0701b34fea6079954385a | 5859    | hashed        |   |
| crates/core/src/stash.rs           | \["source"\]                 | \[\]        | file      | Rust     | 9645854ae6c4adf60930ed224152c992102dad62af43dbda87ae43d0fc385f49 | 13670   | hashed        |   |
| crates/core/src/store.rs           | \["source"\]                 | \[\]        | file      | Rust     | b66ce08c75b7b0a01a1c9938d819e1e7ed680990d19aacccebdc96751c6961f4 | 6096    | hashed        |   |
| crates/core/src/tasks.rs           | \["source"\]                 | \[\]        | file      | Rust     | 0722c6f3607c15319efe7d5b58084ba0e4e0be53c6e35e32323e4c4d2b90376a | 4538    | hashed        |   |
| crates/core/src/toast.rs           | \["source"\]                 | \[\]        | file      | Rust     | ef5f30df7022227fe0c7e67b78fc03383def4f5f335f840ba6b77206d911df3a | 3622    | hashed        |   |
| crates/core/src/usage.rs           | \["source"\]                 | \[\]        | file      | Rust     | 649aa90e1bcf1ca561e34ffe203b73599bbcc5af80a6b73c6e3e470dda46089b | 15405   | hashed        |   |
| crates/core/tests                  | \["source","test"\]          | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/core/tests/garbage.rs       | \["source","test"\]          | \[\]        | file      | Rust     | aadc39120152e94dfd75fc970ba47ce4226c7a1f6090c9d8cfd4c9baed379178 | 7213    | hashed        |   |
| crates/motion                      | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/motion/Cargo.toml           | \["manifest"\]               | \[\]        | file      | TOML     | 84c7617105d966d34c1d3e88cfdd4ee4ddf6e81e8612d2a6f7fd04895dcbf4bf | 224     | hashed        |   |
| crates/motion/LICENSE-APACHE       | \["unknown"\]                | \[\]        | file      | null     | cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30 | 11358   | hashed        |   |
| crates/motion/LICENSE-MIT          | \["unknown"\]                | \[\]        | file      | null     | 39fb5d610502c37f62b3ccc41ea262e9ef28e7a478b3c2a6bac78b8ded1036b6 | 1076    | hashed        |   |
| crates/motion/src                  | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/motion/src/lib.rs           | \["source"\]                 | \[\]        | file      | Rust     | 25884c3293626dab0289d5988fdbd321c8daed79edc0309104fa80028009a0ad | 9757    | hashed        |   |
| crates/platform                    | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/platform/Cargo.toml         | \["manifest"\]               | \[\]        | file      | TOML     | af905d44c11efa101aa0552b52c77569de052c95ecaf7e3f1533a9fb1900af08 | 379     | hashed        |   |
| crates/platform/examples           | \["documentation"\]          | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/platform/examples/probe.rs  | \["documentation","source"\] | \[\]        | file      | Rust     | dac6b4ecddaef98e89740db5b4f6ba0ad6759e05c315bc5173460aa98bdc9e3b | 6663    | hashed        |   |
| crates/platform/src                | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/platform/src/agents.rs      | \["source"\]                 | \[\]        | file      | Rust     | 3f629ece55568791db518334b5c6827e3976d923978cd5756712df6cf8dcb12c | 3153    | hashed        |   |
| crates/platform/src/apps.rs        | \["source"\]                 | \[\]        | file      | Rust     | cad99e08fd55ba63a7db39ad7410503d401c01d98c3d6f70ff69c72781eef056 | 18080   | hashed        |   |
| crates/platform/src/audio.rs       | \["source"\]                 | \[\]        | file      | Rust     | 35c1f1061de4cde742ecda48282b6b69c129db403b0c8fd4c4daa31f006bcdd7 | 15656   | hashed        |   |
| crates/platform/src/clipboard.rs   | \["source"\]                 | \[\]        | file      | Rust     | 24493ba3f1fd9d94c72a47cf0ebc8dadde0d308aee47d81ed3430bf92a82e812 | 8619    | hashed        |   |
| crates/platform/src/files.rs       | \["source"\]                 | \[\]        | file      | Rust     | 61a36b6025435ccb355075df75da3b2095ef5888aa5911d1352a3e9e07018e23 | 1617    | hashed        |   |
| crates/platform/src/image.rs       | \["source"\]                 | \[\]        | file      | Rust     | 6e990b6039da69037f66f245ae635752bbbaca0d2555d54e9f37e2ddce4323a3 | 9974    | hashed        |   |
| crates/platform/src/keys.rs        | \["source"\]                 | \[\]        | file      | Rust     | 792ed4add67ba6cf73de40e0bfb200cbfedd06aa7065106dca95cd45d0cd6839 | 17220   | hashed        |   |
| crates/platform/src/lib.rs         | \["source"\]                 | \[\]        | file      | Rust     | 421f308e8aea2968e8731de06f859c8418b80d332901c78a1d3308cf0d3ac2e7 | 661     | hashed        |   |
| crates/platform/src/media.rs       | \["source"\]                 | \[\]        | file      | Rust     | bb752fb78ef6740f45c23ae13e953ffe5b282e5633cc32eb3bde74ddf3faee66 | 8490    | hashed        |   |
| crates/platform/src/net.rs         | \["source"\]                 | \[\]        | file      | Rust     | 6fd7f7205910469f4e5ca8532ca31b9f21b7f91d06bca064f2366f1066e02983 | 14230   | hashed        |   |
| crates/platform/src/notify.rs      | \["source"\]                 | \[\]        | file      | Rust     | 2c4f7a3c92ebeac9bdd34ff21ff745a71ed95009693e1c82d59b2d282958adf8 | 5369    | hashed        |   |
| crates/platform/src/power.rs       | \["source"\]                 | \[\]        | file      | Rust     | 52655d0d5e0e9f7c4c726eee90e6cd4b5a101f8795f3c7f998a0b0d1a7bceb81 | 7214    | hashed        |   |
| crates/platform/src/privacy.rs     | \["source"\]                 | \[\]        | file      | Rust     | a1609133381bb0576040f898ab5cc6e478771840ea798469251843d884ab87d1 | 2847    | hashed        |   |
| crates/platform/src/sqlite.rs      | \["source"\]                 | \[\]        | file      | Rust     | 955d5696c6ccadd2e7dc6d9ebe4d95e162cbf59d10025d1ab1b7b42aaf00f69a | 3186    | hashed        |   |
| crates/platform/src/stats.rs       | \["source"\]                 | \[\]        | file      | Rust     | fc0010f7f0616c948ec4abe376978c0688c240499b8dd5fffd047ea421fad1b8 | 6319    | hashed        |   |
| crates/platform/src/taskbar.rs     | \["source"\]                 | \[\]        | file      | Rust     | a831698a3988bddc7617547564ea78fce73434deca4ac4924fa52f143c3c5d8f | 5443    | hashed        |   |
| crates/platform/src/tray.rs        | \["source"\]                 | \[\]        | file      | Rust     | 152753e3ade42dbb1f3768d8d28b5c02dddde37efa65367e90141c0cd53ded87 | 13189   | hashed        |   |
| crates/platform/src/util.rs        | \["source"\]                 | \[\]        | file      | Rust     | fd34e37c344e703063c67532ff7250492ebeb9ed707231a912a3281c20811ec9 | 13518   | hashed        |   |
| crates/platform/src/wallpaper.rs   | \["source"\]                 | \[\]        | file      | Rust     | 44d5f6ae7806dec4ed2df95ffa3a9ebf5aaffddde90bb84e323feaae90adc028 | 4681    | hashed        |   |
| crates/platform/src/web.rs         | \["source"\]                 | \[\]        | file      | Rust     | 9959dfd415d8726e9b9c1dea11e17741b41c6054eff372e1dcca2ce8366e4516 | 3141    | hashed        |   |
| crates/platform/src/wins.rs        | \["source"\]                 | \[\]        | file      | Rust     | d2d314220a68987e8a1762c2d4a00cd7ff1f22ccadd267865fe45c5a50de1675 | 18701   | hashed        |   |
| crates/shapes                      | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/shapes/Cargo.toml           | \["manifest"\]               | \[\]        | file      | TOML     | aae15876a56c4a3988cfb5b254302e9179736c6b6fafa124f7caf9f413332201 | 280     | hashed        |   |
| crates/shapes/LICENSE-APACHE       | \["unknown"\]                | \[\]        | file      | null     | cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30 | 11358   | hashed        |   |
| crates/shapes/LICENSE-MIT          | \["unknown"\]                | \[\]        | file      | null     | 39fb5d610502c37f62b3ccc41ea262e9ef28e7a478b3c2a6bac78b8ded1036b6 | 1076    | hashed        |   |
| crates/shapes/src                  | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/shapes/src/color.rs         | \["source"\]                 | \[\]        | file      | Rust     | cdd96e68cba58fbf515aefd89378a14770180f4c0a1ffdfe21d7c51e5507e4d5 | 8668    | hashed        |   |
| crates/shapes/src/geom.rs          | \["source"\]                 | \[\]        | file      | Rust     | a31240299badbc204e6476280d4f3816f6ec1b12cce83de0260f40e8d375e905 | 2227    | hashed        |   |
| crates/shapes/src/lib.rs           | \["source"\]                 | \[\]        | file      | Rust     | 2513accd1ff82f82f6907a12e87df4bab805a5d73a6ba6654fe444469bd5d313 | 153     | hashed        |   |
| crates/shell                       | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/shell/Cargo.toml            | \["manifest"\]               | \[\]        | file      | TOML     | 77118ddd1b5eb5467c73d934cb99855d4b0fde0429e9ecc85dd329fb4d7a2df3 | 625     | hashed        |   |
| crates/shell/build.rs              | \["source"\]                 | \[\]        | file      | Rust     | 0e905548ab2c899625d8fb41285844ec69be19f47532b94831111a705b46f657 | 560     | hashed        |   |
| crates/shell/res                   | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/shell/res/smooth.ico        | \["unknown"\]                | \[\]        | file      | null     | a5f1a65addc324ff6c83cec0f4da7fea6c4da6d01f521ab73a0421e3b29a72ea | 50897   | hashed        |   |
| crates/shell/res/smooth.manifest   | \["unknown"\]                | \[\]        | file      | null     | 555202042832d9684b7c1f45edd68dca3bd69d052be6b3154bf883cc65d88762 | 1144    | hashed        |   |
| crates/shell/src                   | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/shell/src/acts.rs           | \["source"\]                 | \[\]        | file      | Rust     | 9975f726e263b6efeb438f5ff6257d4a0e638611670dac495f1d4d9fdd2cc0b6 | 24019   | hashed        |   |
| crates/shell/src/app.rs            | \["source"\]                 | \[\]        | file      | Rust     | 3c6d99ca1d1c52d5431b393ad7203163c0548a26f7da73c9b801ff29e9b7e229 | 74891   | hashed        |   |
| crates/shell/src/clips.rs          | \["source"\]                 | \[\]        | file      | Rust     | 009bf2d21a354aa644d3a56ce438d611843f3e860f5a11c6c4709a8f083e3710 | 20252   | hashed        |   |
| crates/shell/src/drop.rs           | \["source"\]                 | \[\]        | file      | Rust     | f9c9dda6c7ba549c19af3f249246bad17cc9be030b68e7b21131fb4cff656704 | 4284    | hashed        |   |
| crates/shell/src/guard.rs          | \["source"\]                 | \[\]        | file      | Rust     | 992b19797333f2baa0eea84f2558cc8d83f4b179216e8c5a128d5ad8a7ce9721 | 3782    | hashed        |   |
| crates/shell/src/icons.rs          | \["source"\]                 | \[\]        | file      | Rust     | 968be44b8b5ae20eed9292f435179c74482fa97b8b5c713a65225d08752b76c9 | 1454    | hashed        |   |
| crates/shell/src/input.rs          | \["source"\]                 | \[\]        | file      | Rust     | 993be87294be8636ded82fbd8021136057726d627f6d33f9469b8959f78f1e49 | 50285   | hashed        |   |
| crates/shell/src/install.rs        | \["source"\]                 | \[\]        | file      | Rust     | 4d756448bec823b77955c1badb596127ccf7266642240275bdde1d81de53e6f0 | 11963   | hashed        |   |
| crates/shell/src/jobs.rs           | \["source"\]                 | \[\]        | file      | Rust     | 2047271b55c401e37c4e808a3ac1da486c4f416cf793fdce7aae597962bf7d8c | 18744   | hashed        |   |
| crates/shell/src/layout.rs         | \["source"\]                 | \[\]        | file      | Rust     | daed84b6dc612ff82142896b5710272d88efec94f61c27f2fc9f9a6dc451184e | 6739    | hashed        |   |
| crates/shell/src/main.rs           | \["source"\]                 | \[\]        | file      | Rust     | d7536353458335fc7a79a66ca7f1ea69014d1c53b75af5e2a656f9eaaf5c9030 | 4344    | hashed        |   |
| crates/shell/src/overlay.rs        | \["source"\]                 | \[\]        | file      | Rust     | e30a6bf3579e32b1d462d53a357af71593ad483a458129eb719b88fc183b4e4e | 36110   | hashed        |   |
| crates/shell/src/pick.rs           | \["source"\]                 | \[\]        | file      | Rust     | 10b8b66ffca726fa46df8e726cdd77d58c42502b2eff9515a01f27c84f1717d2 | 4530    | hashed        |   |
| crates/shell/src/render.rs         | \["source"\]                 | \[\]        | file      | Rust     | e992741dc0e0c60b8e2544dcbb0a3d17175194ee0fb8799d8d6f1f80259aec81 | 30246   | hashed        |   |
| crates/shell/src/search.rs         | \["source"\]                 | \[\]        | file      | Rust     | e13b4519b746d1a710503c5645aa6dec1a06f3029bb278ea5891d215bd5b380a | 12587   | hashed        |   |
| crates/shell/src/state.rs          | \["source"\]                 | \[\]        | file      | Rust     | 3c64282744eee87bf7509175f553c3c10da12fc83780bf18d8d6958dca7fdaa0 | 17708   | hashed        |   |
| crates/shell/src/surface.rs        | \["source"\]                 | \[\]        | file      | Rust     | e83bc3798ed66df7e728346824fc4ec122b7be6dea135373193983e041c4bfcf | 34730   | hashed        |   |
| crates/shell/src/take.rs           | \["source"\]                 | \[\]        | file      | Rust     | 04ce41ee8affd0f3ea3dff2ac9fec9ee6920aca1b0afbe0ac11b5539ee509875 | 5628    | hashed        |   |
| crates/shell/src/ui.rs             | \["source"\]                 | \[\]        | file      | Rust     | ef77f031373e1f074a9c4ffb0dd6cd7e0387ed15d175418988275ef7d9980478 | 16554   | hashed        |   |
| crates/shell/src/uia.rs            | \["source"\]                 | \[\]        | file      | Rust     | 5ec3d44b89a1389002a5687d0213795c2ed6b5f95a24d4f698405c3ce7580f65 | 17962   | hashed        |   |
| crates/shell/src/update.rs         | \["source"\]                 | \[\]        | file      | Rust     | e4a1f832a06fd2d1f8ce154b51150c6f6e253b01e5c13b2f280dd34b47e884de | 8390    | hashed        |   |
| crates/shell/src/views             | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| crates/shell/src/views/bar.rs      | \["source"\]                 | \[\]        | file      | Rust     | 6ded607f73542fd13ffa6944a0295492760eaa8d13d65068f80d7ddb59432506 | 30119   | hashed        |   |
| crates/shell/src/views/clips.rs    | \["source"\]                 | \[\]        | file      | Rust     | 9a4381ae3c7a84bf48d5a659c4067e7670e16d7aa48ad6c03d8aabecc9c23aa5 | 15964   | hashed        |   |
| crates/shell/src/views/home.rs     | \["source"\]                 | \[\]        | file      | Rust     | d4221f5b63b195630081c67a2a016e26e24e91cd383308a1c764dd209b24a29a | 17533   | hashed        |   |
| crates/shell/src/views/menu.rs     | \["source"\]                 | \[\]        | file      | Rust     | 777a3f0dc2fdcd1c7bfe8f6c0de1c41c929339f4aae727f8e42988d45c8e688c | 7931    | hashed        |   |
| crates/shell/src/views/mod.rs      | \["source"\]                 | \[\]        | file      | Rust     | 8ae2dafa7e6a27778bd198bd9818ec88188ac0a9f4dfb5e4cc4fdb6a82d797e5 | 8210    | hashed        |   |
| crates/shell/src/views/quick.rs    | \["source"\]                 | \[\]        | file      | Rust     | d646fceeae7324ce7c493a6e6feba555936abcd0191012e90e8d900ab42a2242 | 18057   | hashed        |   |
| crates/shell/src/views/settings.rs | \["source"\]                 | \[\]        | file      | Rust     | 6e7e78b9d081f5bb9d66e44d9b5f1c8cfab9d81cb017e5b95742e0fd9d056c4d | 26599   | hashed        |   |
| crates/shell/src/views/start.rs    | \["source"\]                 | \[\]        | file      | Rust     | bcd7c17f4aad7499894a87a3dd8dcc455f2d0e25c72aa29721c1acdb31a60279 | 8789    | hashed        |   |
| crates/shell/src/views/switcher.rs | \["source"\]                 | \[\]        | file      | Rust     | 3f4c209f5033c136cb056bd358b258e0168df16943ba7617eaa09b8aac67d3a9 | 4122    | hashed        |   |
| crates/shell/src/views/update.rs   | \["source"\]                 | \[\]        | file      | Rust     | ad6e0e9c74bdaacf7935dfe662a7d62da1b72156609f5bf767ac4b134973d2c2 | 5215    | hashed        |   |
| crates/shell/src/views/welcome.rs  | \["source"\]                 | \[\]        | file      | Rust     | d675d4f104b5917552fa76de06293021511ccf41b42d8ac219e62ab32320381a | 5036    | hashed        |   |
| crates/shell/src/views/widgets.rs  | \["source"\]                 | \[\]        | file      | Rust     | 79be0319ac84084737435a755e34b64ff85beb7819cc01e7bb45caae08033419 | 23331   | hashed        |   |
| crates/shell/src/win.rs            | \["source"\]                 | \[\]        | file      | Rust     | 77074000846c6468fecc2700cac8112cd337a645eed4dfaaffbea385717a79e0 | 14156   | hashed        |   |
| docs                               | \["documentation"\]          | \[\]        | directory |          |                                                                  |         |               | enumerated |
| docs/DESIGN.md                     | \["documentation"\]          | \[\]        | file      | Markdown | ae7a4f571732df105a3f2245e04b76f49cb0d0f35a5818fcab22b678a74c96ae | 19418   | hashed        |   |
| docs/images                        | \["documentation"\]          | \[\]        | directory |          |                                                                  |         |               | enumerated |
| docs/images/banner.webp            | \["documentation"\]          | \[\]        | file      | null     | b7d5d30332370a67d6bac9927f77c83aaee15f92ac1749e644e0a5f5ce90cded | 3750868 | hashed        |   |
| docs/images/clipboard.jpg          | \["documentation"\]          | \[\]        | file      | null     | fe4ecc51dbfb73ad6a7b190e8b7f59701734870d7c7e3324770d75947d49ea5f | 97432   | hashed        |   |
| docs/images/dark.jpg               | \["documentation"\]          | \[\]        | file      | null     | 9867fede1741ef29565d65f41e78675888ce6ca5c7e09b7746ac1e9b5b43cc3c | 203065  | hashed        |   |
| docs/images/light.jpg              | \["documentation"\]          | \[\]        | file      | null     | c1adc491025abc7d4a5fe7c7cf97a84fc1869d136348e17e8840fbed2212f846 | 182648  | hashed        |   |
| film                               | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| film/.gitignore                    | \["config"\]                 | \[\]        | file      | null     | e043ecdc17c9b71841ad7242f0c67db89183fee94a4b44ae5689f665990fc0d6 | 53      | hashed        |   |
| film/README.md                     | \["documentation"\]          | \[\]        | file      | Markdown | bc20047a120343f2d528cfe3cb87e33ed99bc2b8a9d887792ccd44b02061c356 | 1749    | hashed        |   |
| film/build.sh                      | \["source"\]                 | \[\]        | file      | Shell    | f623e33c97e973e2f9f51dd48dcaea2099e8bf19bb8b20aa840bee21d5f9bbca | 2099    | hashed        |   |
| film/src                           | \["source"\]                 | \[\]        | directory |          |                                                                  |         |               | enumerated |
| film/src/art.py                    | \["source"\]                 | \[\]        | file      | Python   | eb74033c3dfd8af559efc36bd6e242707ccaba30ce527cab93e451dba741baf5 | 3194    | hashed        |   |
| film/src/banner.py                 | \["source"\]                 | \[\]        | file      | Python   | 88f5e21396b6a504c5dd26671bcf9a3fbdda1526e13bc6af45216151987f049a | 4347    | hashed        |   |
| film/src/film.py                   | \["source"\]                 | \[\]        | file      | Python   | d7877170a7ba497b3b1f2ec546230f0cd85c4b45ff7a6f7ff498975c6f8e3c6c | 46001   | hashed        |   |
| film/src/final.py                  | \["source"\]                 | \[\]        | file      | Python   | ad33db9cb1b8d1266e6f0981dbef28c65e1ea76cc727159b55ed96fb843bcaec | 1883    | hashed        |   |
| film/src/gl.py                     | \["source"\]                 | \[\]        | file      | Python   | ce2ec0ef2db87968f10321040ee6bee4e129ee64a4eee4c741ce72382630dc27 | 1935    | hashed        |   |
| film/src/music.py                  | \["source"\]                 | \[\]        | file      | Python   | 72e9752ce65ef61822cd87d87c833b51565388f053c2dc8c4f84f31ca7e57be7 | 2077    | hashed        |   |
| film/src/proxy.py                  | \["source"\]                 | \[\]        | file      | Python   | a65bada3dec6c0734c2410f188ef73bcd534e8e90e4045084a995ef1bd658777 | 1308    | hashed        |   |
| film/src/shots.py                  | \["source"\]                 | \[\]        | file      | Python   | 28ff63466a5fe97b5a048df1b16cf5da6892ef30eca5dbbc9af99a81a55dd16d | 893     | hashed        |   |
| film/src/silk.glsl                 | \["source"\]                 | \[\]        | file      | null     | 20850b518c472b8c079cf95803fd615b60fb80a23f33c4ec3c13255ecc16ec3e | 1758    | hashed        |   |
| film/src/sound.py                  | \["source"\]                 | \[\]        | file      | Python   | fec4a4bcfe99ce65813ed7303a9017632fec05d649dc09271a073c43f4cc6ec3 | 13363   | hashed        |   |
| film/src/stage.py                  | \["source"\]                 | \[\]        | file      | Python   | 36d9b2b5fa37168f37ebf6cb2a9cccc985e09286c446bb064392beb8e75657c4 | 21820   | hashed        |   |
| film/src/still.py                  | \["source"\]                 | \[\]        | file      | Python   | d3dd7a502c2d87a02f6529634547884ddb7a82990073d15d465996e52b6fd9d8 | 628     | hashed        |   |
| film/src/walls.py                  | \["source"\]                 | \[\]        | file      | Python   | 537511e04fe2f6ce4ebf4b99bf98e7a6cfe6d1204998f02f05e45b7e05c6d4e6 | 906     | hashed        |   |
| film/win                           | \["unknown"\]                | \[\]        | directory |          |                                                                  |         |               | enumerated |
| film/win/w.html                    | \["unknown"\]                | \[\]        | file      | HTML     | c62ed29a37a6457e73e707df322b8178211fce24ede38ed71af57a06d4d7770c | 7265    | hashed        |   |
| rustfmt.toml                       | \["unknown"\]                | \[\]        | file      | TOML     | d59588ae660a49c60a50782c7a22f2d9ee9818f20cc5f3e834db91ce47aff84b | 45      | hashed        |   |

## relationships

\[\]

## parse_failures

\[\]

## exclusions

| path | entry_kind | reason          | pattern |
|------|------------|-----------------|---------|
| .git | directory  | default-ignored | .git/   |

## languages

\["HTML","Markdown","Python","Rust","Shell","TOML","Text","YAML"\]

## manifests

\["Cargo.lock","Cargo.toml","crates/compose/Cargo.toml","crates/core/Cargo.toml","crates/motion/Cargo.toml","crates/platform/Cargo.toml","crates/shapes/Cargo.toml","crates/shell/Cargo.toml"\]

## vcs

| Key   | Value                                    |
|-------|------------------------------------------|
| kind  | git                                      |
| head  | bb7839b2af36fa1b388bcac12f394ab8915d536e |
| dirty | null                                     |

## provenance

| Key              | Value      |
|------------------|------------|
| importer         | rea-agents |
| importer_version | 7.2.0      |
| caller           | rea-cli    |

## limitations

\["Path identity is revalidated around operations; Node lacks portable descriptor-relative openat traversal, so a syscall-boundary pathname race remains."\]
