@Entry
@ComponentV2
struct Index {
  @Local confirmed: boolean = false;

  build() {
    Column({ space: 12 }) {
      Text($r('app.string.home_title'))
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
        .margin({ top: 72 })

      Text($r('app.string.home_subtitle'))
        .fontSize(14)
        .fontColor($r('app.color.text_secondary'))

      Column({ space: 16 }) {
        Row({ space: 16 }) {
          Column()
            .width(64)
            .height(64)
            .borderRadius(32)
            .backgroundColor($r('app.color.accent_muted'))

          Column({ space: 4 }) {
            Text($r('app.string.home_card_title'))
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.text_primary'))

            Text($r('app.string.home_card_subtitle'))
              .fontSize(13)
              .fontColor($r('app.color.text_secondary'))
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
        }
        .width('100%')
      }
      .padding(20)
      .backgroundColor($r('app.color.surface'))
      .borderRadius(16)
      .width('86%')
      .margin({ top: 24 })
      .alignItems(HorizontalAlign.Start)

      Button(this.confirmed ? $r('app.string.home_confirmed') : $r('app.string.home_confirm'))
        .width('60%')
        .height(44)
        .backgroundColor($r('app.color.accent'))
        .fontColor('#FFFFFF')
        .borderRadius(12)
        .margin({ top: 32 })
        .onClick(() => {
          this.confirmed = !this.confirmed;
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.app_background'))
    .alignItems(HorizontalAlign.Center)
  }
}
