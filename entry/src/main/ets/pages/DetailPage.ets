interface MockIngredient {
  name: string;
  measure: string;
}

@ComponentV2
struct IngredientItem {
  @Param name: string = '';
  @Param measure: string = '';

  build() {
    Column({ space: 4 }) {
      Column()
        .width(48)
        .height(48)
        .borderRadius(10)
        .backgroundColor('#E3EDDF')
      Text(this.measure)
        .fontSize(11)
        .fontColor('#66705F')
      Text(this.name)
        .fontSize(12)
        .fontWeight(FontWeight.Medium)
        .fontColor('#232A20')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .alignItems(HorizontalAlign.Center)
    .padding(6)
    .backgroundColor('#FFFFFF')
    .borderRadius(10)
  }
}

@Entry
@ComponentV2
struct DetailPage {
  @Local mealName: string = '印尼牛肉仁当';
  @Local category: string = '牛肉';
  @Local area: string = '马来西亚';
  @Local instructions: string =
    '1. 锅中倒油，中火加热，放入牛肉块煎至表面金黄。' +
    '2. 加入香料酱，翻炒约 5 分钟直至香味释出。' +
    '3. 倒入椰浆，大火煮开后转小火慢炖 1.5 小时，期间不时搅拌。' +
    '4. 炖至酱汁浓稠并均匀裹在牛肉上，加盐调味即可。' +
    '5. 配米饭食用风味最佳。';

  private ingredients: MockIngredient[] = [
    { name: '牛肉', measure: '1千克' },
    { name: '椰浆', measure: '400毫升' },
    { name: '香茅', measure: '2根' },
    { name: '南姜', measure: '3厘米' },
    { name: '姜黄', measure: '1茶匙' },
    { name: '干辣椒', measure: '10个' },
    { name: '大蒜', measure: '4瓣' },
    { name: '红葱头', measure: '8个' },
    { name: '生姜', measure: '2厘米' },
    { name: '盐', measure: '适量' },
  ];

  build() {
    Column() {
      Column()
        .width('100%')
        .height(260)
        .backgroundColor('#C8DCC2')

      Scroll() {
        Column({ space: 16 }) {
          Row() {
            Column({ space: 4 }) {
              Text(this.mealName)
                .fontSize(22)
                .fontWeight(FontWeight.Bold)
                .fontColor('#232A20')
              Row({ space: 8 }) {
                Text(this.category)
                  .fontSize(12)
                  .fontColor('#FFFFFF')
                  .backgroundColor('#4C7A3F')
                  .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                  .borderRadius(12)
                Text(this.area)
                  .fontSize(12)
                  .fontColor('#4C7A3F')
                  .backgroundColor('#E3EDDF')
                  .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                  .borderRadius(12)
              }
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)
          }
          .width('100%')

          Text('食材')
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#232A20')
            .width('100%')

          Grid() {
            ForEach(this.ingredients, (item: MockIngredient) => {
              GridItem() {
                IngredientItem({ name: item.name, measure: item.measure })
              }
            })
          }
          .columnsTemplate('1fr 1fr 1fr 1fr 1fr')
          .columnsGap(8)
          .rowsGap(8)
          .width('100%')

          Text('做法')
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#232A20')
            .width('100%')

          Text(this.instructions)
            .fontSize(14)
            .fontColor('#3A3A3A')
            .lineHeight(24)
            .width('100%')

          Blank().height(32)
        }
        .padding({ left: 16, right: 16, top: 16 })
        .width('100%')
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F7F8F5')
  }
}
