## 1.1.0

- Bundle tunnel agent v3.2.0, which ships real aarch64 (arm64) and armv7
  binaries. 1.0.3 declared those architectures but pinned agent v3.0.0, an
  amd64-only image, so the add-on installed and then failed to start on ARM
  boards with "exec format error"
- Home Assistant Green, Home Assistant Yellow and Raspberry Pi 4/5 are aarch64
  and are covered by this
- The add-on now refuses to start with an explicit message if the bundled
  binary does not match the machine architecture, instead of the bare
  "exec format error"

## 1.0.3

- Add multi-arch support: aarch64 (arm64) and armv7 in addition to amd64

## 1.0.2

- Add add-on icon and logo

## 1.0.1

- Remove API URL configuration option (endpoint is bundled in the agent binary)

## 1.0.0

- Initial release
- Support for Nubulus Tunnel agent v3.0.0
- Configuration via Home Assistant UI (token, log level, API URL)
- amd64 architecture support
