# How to implement a TCP Server

HarmonyOS smart watch codelab that runs a minimal HTTP server on the watch over a Network Kit `TCPSocketServer`. When the page shows, the server listens on `0.0.0.0:4567`; each request is parsed (method, URL, protocol, headers, body), its URL is added to an on-screen log, and the server answers `200 OK` with the parsed request echoed as JSON, then closes the connection. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page; server code in plain TypeScript (`http_server.ts`) |
| SDK | HarmonyOS 5.1.0(18), compatible (`build-profile.json5`; no `targetSdkVersion`) |
| Kits | Network Kit (`socket.constructTCPSocketServerInstance`), ArkTS (`buffer`) |
| Permissions | `ohos.permission.INTERNET` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/lib/http_server.ts` | `initTCPServer(port, handler)`, per-connection `message` handler, `parseHttpRequest`, response writer |
| `entry/src/main/ets/pages/Index.ets` | Starts the server on port 4567 in `onPageShow`, shows the request log |

## Testing the server

- The port is `4567` in `Index.ets` (the README examples use 6060; the code wins).
- From a computer connected over HDC, forward the port and call it locally: `hdc fport tcp:4567 tcp:4567`, then `curl http://localhost:4567/api?x=1`. On the same Wi-Fi you can also call the watch IP directly.

## How the server works (gotchas)

- One `message` event is treated as one complete HTTP request; large or split requests are not reassembled.
- The response uses `\n` instead of `\r\n` between header lines and `Content-Length` is the string length, not the UTF-8 byte length.
- `initTCPServer` runs on every `onPageShow`, so returning to the app tries to listen again on the same port.
- The log `ForEach` uses the text as key, so identical request URLs collapse into one row.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
