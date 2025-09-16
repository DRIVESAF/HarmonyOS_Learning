// @Preview
@Component
export struct MyButton {
  @Prop message:string = '主要按钮'
  @Prop color:string = '#3e86a0'

  build() {
    Row({space: 10}) {
      Button(this.message)
        .type(ButtonType.Normal)
        .backgroundColor(this.color)
    }
  }
}