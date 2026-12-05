@ComponentV2
export struct MealCard {
  @Param mealName: string = '';
  @Param category: string = '';
  @Param thumbUrl: string = '';
  @Param thumbColor: string = '#C8DCC2';
  @Param areaEmoji: string = '🍽';
  @Param onTap: () => void = () => {};

  build() {
    Column({ space: 8 }) {
      Stack({ alignContent: Alignment.Center }) {
        Column()
          .width('100%')
          .height(110)
          .borderRadius(10)
          .backgroundColor(this.thumbColor)

        if (this.thumbUrl !== '') {
          Image(this.thumbUrl)
            .width('100%')
            .height(110)
            .borderRadius(10)
            .objectFit(ImageFit.Cover)
        } else {
          Text(this.areaEmoji)
            .fontSize(44)
        }
      }
      .width('100%')
      .height(110)

      Text(this.mealName)
        .fontSize(13)
        .fontWeight(FontWeight.Medium)
        .fontColor('#232A20')
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

      Text(this.category)
        .fontSize(11)
        .fontColor('#66705F')
        .width('100%')
    }
    .padding(10)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .onClick(() => {
      this.onTap();
    })
  }
}
