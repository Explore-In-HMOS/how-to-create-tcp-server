import { initTCPServer } from '../lib/http_server';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State logs: Array<string> = [];

  onPageShow(): void {
    this.startHttpServer();
  }

  startHttpServer() {
    initTCPServer(4567, async (request) => {
      this.logs.push("New request: " + request.url)
      console.log(JSON.stringify(request))
      return {
        status: "200 OK",
        result: `This is my mobile server.${JSON.stringify(request, null, 2)}`,
      }
    });
  }

  build() {
    RelativeContainer() {
      Scroll() {
        Column() {
          Text("Server up @4567 port.")
            .id('HelloWorld')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
          ForEach(this.logs, (data: string) => {
            Text(data)
          })
        }
        .alignItems(HorizontalAlign.Center)
        .justifyContent(FlexAlign.Center)
        .width('100%')
        .padding({ top: 50, bottom: 50 })
      }
      .height('100%')
    }
    .padding({ left: 20, right: 20 })
    .height('100%')
    .width('100%')
  }
}