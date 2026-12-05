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
  @Local mealName: string = 'Beef Rendang';
  @Local category: string = 'Beef';
  @Local area: string = 'Malaysian';
  @Local instructions: string =
    'Heat oil in a large pan over medium-high heat. Add the beef and cook until browned on all sides. ' +
    'Add the spice paste and cook, stirring frequently, for about 5 minutes until fragrant. ' +
    'Pour in the coconut milk and bring to a boil. Reduce heat and simmer for 1.5 hours, ' +
    'stirring occasionally, until the sauce has thickened and coated the beef. ' +
    'Season with salt to taste and serve with steamed rice.';

  private ingredients: MockIngredient[] = [
    { name: 'Beef', measure: '1kg' },
    { name: 'Coconut Milk', measure: '400ml' },
    { name: 'Lemongrass', measure: '2 stalks' },
    { name: 'Galangal', measure: '3cm' },
    { name: 'Turmeric', measure: '1 tsp' },
    { name: 'Chilli', measure: '10 dried' },
    { name: 'Garlic', measure: '4 cloves' },
    { name: 'Shallots', measure: '8' },
    { name: 'Ginger', measure: '2cm' },
    { name: 'Salt', measure: 'to taste' },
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
            .lineHeight(22)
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
