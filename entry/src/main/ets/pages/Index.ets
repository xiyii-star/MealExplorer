interface MockMeal {
  id: string;
  name: string;
  thumb: string;
}

@Entry
@ComponentV2
struct Index {
  @Local currentCategory: string = 'Beef';
  @Local randomMealName: string = 'Beef Rendang';

  private categories: string[] = [
    'Beef', 'Chicken', 'Dessert', 'Lamb', 'Pasta', 'Seafood', 'Vegetarian', 'Vegan'
  ];

  private meals: MockMeal[] = [
    { id: '1', name: 'Beef Rendang', thumb: '' },
    { id: '2', name: 'Massaman Beef', thumb: '' },
    { id: '3', name: 'Spiced Meatballs', thumb: '' },
    { id: '4', name: 'Beef Wellington', thumb: '' },
    { id: '5', name: 'Chilli Con Carne', thumb: '' },
    { id: '6', name: 'Beef Ramen', thumb: '' },
  ];

  @Builder
  RandomCard() {
    Column({ space: 8 }) {
      Row({ space: 12 }) {
        Column()
          .width(80)
          .height(80)
          .borderRadius(12)
          .backgroundColor($r('app.color.accent_muted'))

        Column({ space: 4 }) {
          Text('随机推荐')
            .fontSize(12)
            .fontColor($r('app.color.text_secondary'))
          Text(this.randomMealName)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.text_primary'))
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          Text('Beef · Malaysian')
            .fontSize(12)
            .fontColor($r('app.color.text_secondary'))
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')

      Button('换一个食谱')
        .width('100%')
        .height(40)
        .backgroundColor($r('app.color.accent'))
        .fontColor('#FFFFFF')
        .fontSize(14)
        .borderRadius(10)
        .onClick(() => {
          this.randomMealName = this.meals[Math.floor(Math.random() * this.meals.length)].name;
        })
    }
    .padding(16)
    .backgroundColor($r('app.color.surface'))
    .borderRadius(16)
    .width('100%')
    .shadow({ radius: 4, color: '#0D000000', offsetY: 2 })
  }

  @Builder
  CategoryChips() {
    List({ space: 8 }) {
      ForEach(this.categories, (cat: string) => {
        ListItem() {
          Text(cat)
            .fontSize(13)
            .fontColor(this.currentCategory === cat ? '#FFFFFF' : $r('app.color.text_primary'))
            .backgroundColor(this.currentCategory === cat ? $r('app.color.accent') : $r('app.color.surface'))
            .padding({ left: 16, right: 16, top: 8, bottom: 8 })
            .borderRadius(20)
            .onClick(() => {
              this.currentCategory = cat;
            })
        }
      })
    }
    .listDirection(Axis.Horizontal)
    .scrollBar(BarState.Off)
    .height(40)
    .width('100%')
  }

  @Builder
  MealGrid() {
    Grid() {
      ForEach(this.meals, (meal: MockMeal) => {
        GridItem() {
          Column({ space: 8 }) {
            Column()
              .width('100%')
              .height(110)
              .borderRadius(10)
              .backgroundColor($r('app.color.accent_muted'))

            Text(meal.name)
              .fontSize(13)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.text_primary'))
              .maxLines(2)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
              .width('100%')

            Text(this.currentCategory)
              .fontSize(11)
              .fontColor($r('app.color.text_secondary'))
              .width('100%')
          }
          .padding(10)
          .backgroundColor($r('app.color.surface'))
          .borderRadius(12)
        }
      })
    }
    .columnsTemplate('1fr 1fr')
    .columnsGap(12)
    .rowsGap(12)
    .width('100%')
  }

  @Builder
  BottomNav() {
    Row() {
      Column({ space: 4 }) {
        Text('🍽')
          .fontSize(20)
        Text('首页')
          .fontSize(11)
          .fontColor($r('app.color.accent'))
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Center)

      Column({ space: 4 }) {
        Text('📊')
          .fontSize(20)
        Text('统计')
          .fontSize(11)
          .fontColor($r('app.color.text_secondary'))
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Center)
    }
    .width('100%')
    .height(60)
    .backgroundColor($r('app.color.surface'))
    .padding({ bottom: 4 })
  }

  build() {
    Column() {
      Scroll() {
        Column({ space: 16 }) {
          Text('MealExplorer')
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.text_primary'))
            .width('100%')
            .margin({ top: 20 })

          this.RandomCard()

          Text('分类浏览')
            .fontSize(15)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.text_primary'))
            .width('100%')

          this.CategoryChips()

          Text(`${this.currentCategory} 菜谱`)
            .fontSize(15)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.text_primary'))
            .width('100%')

          this.MealGrid()
        }
        .padding({ left: 16, right: 16 })
        .width('100%')
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)

      this.BottomNav()
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.app_background'))
  }
}
