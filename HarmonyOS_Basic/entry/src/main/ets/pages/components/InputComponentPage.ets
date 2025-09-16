@Entry
@Component
struct InputComponentPage {
  @State normalText: string = ''
  @State password: string = ''
  @State email: string = ''
  @State phoneNumber: string = ''
  @State focusedText: string = '点击输入框试试'
  controller: TextInputController = new TextInputController()

  build() {
    Scroll() {
      Column({ space: 20 }) {
        // 基础文本输入框
        Text('基础文本输入').fontSize(16)
        TextInput({ placeholder: '请输入普通文本' })
          .width('90%')
          .height(40)
          .onChange((value: string) => {
            this.normalText = value
          })

        // 密码输入框
        Text('密码输入').fontSize(16)
        TextInput({ placeholder: '请输入密码' })
          .width('90%')
          .height(40)
          .type(InputType.Password)
          .maxLength(16)
          .onSubmit((enterKey: EnterKeyType) => {
            // 使用状态变量而不是回调参数
            console.log("提交的密码:", this.password)
          })

        // 带格式验证的邮箱输入
        Text('邮箱输入').fontSize(16)
        TextInput({ placeholder: 'example@domain.com' })
          .width('90%')
          .height(40)
          .enterKeyType(EnterKeyType.Search)
          .contentType(ContentType.EMAIL_ADDRESS)
          .onChange((value: string) => {
            this.email = value
          })

        // 电话号码输入
        Text('电话号码').fontSize(16)
        TextInput({ placeholder: '13812345678' })
          .width('90%')
          .height(40)
          .maxLength(11)
          .type(InputType.Number)
          .onChange((value: string) => {
            this.phoneNumber = value
          })

        // 控制器使用示例
        Text('控制器操作').fontSize(16)
        TextInput({
          placeholder: '点击自动全选',
          controller: this.controller  // 正确设置控制器
        })
          .width('90%')
          .height(40)
          .defaultFocus(true)
          .onFocus(() => {
            this.controller.setTextSelection(0, 20)
          })

        // 输入状态显示
        Text(`当前输入内容：${this.normalText}`)
          .fontColor(Color.Blue)
          .width('90%')
      }
      .width('100%')
      .padding(10)
    }
    .scrollBar(BarState.Auto)
    .scrollBarColor(Color.Gray)
  }
}