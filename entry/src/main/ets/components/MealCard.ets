@ComponentV2
export struct MealCard {
  @Param mealName: string = '';
  @Param category: string = '';
  @Param thumbUrl: string = '';
  @Param thumbColor: string = '#C8DCC2';
  @Param onTap: () => void = () => {};

  build() {
    Column({ space: 8 }) {
      if (this.thumbUrl !== '') {
        Image(this.thumbUrl)
          .width('100%')
          .height(110)
          .borderRadius(10)
          .objectFit(ImageFit.Cover)
      } else {
        Column()
          .width('100%')
          .height(110)
          .borderRadius(10)
          .backgroundColor(this.thumbColor)
      }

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
