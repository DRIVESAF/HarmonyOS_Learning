@Entry
@Component
struct ImageComponentPage {
  @State imageScale: number = 1.0
  @State imageOpacity: number = 1.0
  private grayscaleMatrix: ColorFilter = [
    0.299, 0.587, 0.114, 0, 0,
    0.299, 0.587, 0.114, 0, 0,
    0.299, 0.587, 0.114, 0, 0,
    0,     0,     0,     1, 0
  ]

  private sepiaMatrix: ColorFilter = [
    0.393, 0.769, 0.189, 0, 0,
    0.349, 0.686, 0.168, 0, 0,
    0.272, 0.534, 0.131, 0, 0,
    0,     0,     0,     1, 0
  ]

  private identityMatrix: ColorFilter = [
    1, 0, 0, 0, 0,
    0, 1, 0, 0, 0,
    0, 0, 1, 0, 0,
    0, 0, 0, 1, 0
  ]

  @State currentFilter: ColorFilter = this.identityMatrix
  @State isPlaying: boolean = false
  private localImage: Resource = $r('app.media.cat')
  private networkImage: string = 'https://first-buckt.oss-cn-nanjing.aliyuncs.com/20250427/QQ%E5%9B%BE%E7%89%8720250424185606_82092.jpg'

  build() {
    Scroll() {
      Column({ space: 20 }) {
        Text('Image组件示例')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 20, bottom: 10 })

        // 基本图片显示部分
        Text('本地图片与网络图片显示')
          .fontSize(16)
          .fontColor(Color.Black)
          .width('90%')
          .textAlign(TextAlign.Start)

        Row({ space: 20 }) {
          Image(this.localImage)
            .width(100)
            .height(100)
            .objectFit(ImageFit.Contain)
            .border({ width: 1, color: Color.Gray })

          Image(this.networkImage)
            .width(100)
            .height(100)
            .objectFit(ImageFit.Contain)
            .border({ width: 1, color: Color.Gray })
        }

        Divider().width('90%').color(Color.Gray)

        // 缩放和透明度控制部分
        Text('图片缩放和透明度控制')
          .fontSize(16)
          .fontColor(Color.Black)
          .width('90%')
          .textAlign(TextAlign.Start)

        Image(this.localImage)
          .width(150)
          .height(150)
          .objectFit(ImageFit.Contain)
          .scale({ x: this.imageScale, y: this.imageScale })
          .opacity(this.imageOpacity)
          .border({ width: 1, color: Color.Gray })

        Row({ space: 20 }) {
          Button('放大').onClick(() => this.imageScale += 0.1)
          Button('缩小').onClick(() => this.imageScale -= 0.1)
          Button('淡出').onClick(() => this.imageOpacity -= 0.1)
          Button('淡入').onClick(() => this.imageOpacity += 0.1)
        }

        Divider().width('90%').color(Color.Gray)

        // 滤镜效果部分
        Image($r('app.media.cat'))
          .width(200)
          .height(200)
          .colorFilter(this.currentFilter)

        Row({ space: 10 }) {
          Button('灰度滤镜').onClick(() => this.currentFilter = this.grayscaleMatrix)
          Button('复古滤镜').onClick(() => this.currentFilter = this.sepiaMatrix)
          Button('恢复原图').onClick(() => this.currentFilter = this.identityMatrix)
        }

        Divider().width('90%').color(Color.Gray)

        // 动画效果部分
        Text('图片动画效果')
          .fontSize(16)
          .fontColor(Color.Black)
          .width('90%')
          .textAlign(TextAlign.Start)

        Image(this.localImage)
          .width(150)
          .height(150)
          .objectFit(ImageFit.Contain)
          .rotate({ angle: this.isPlaying ? 360 : 0 })
          .animation({ duration: 2000, curve: Curve.EaseInOut })

        Button(this.isPlaying ? '停止旋转' : '开始旋转')
          .onClick(() => this.isPlaying = !this.isPlaying)

        // 底部空白撑开内容区域
        Blank()
          .height(40)
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Auto)
    .scrollBarColor(Color.Gray)
    .scrollBarWidth(6)
    .layoutWeight(1)
  }
}