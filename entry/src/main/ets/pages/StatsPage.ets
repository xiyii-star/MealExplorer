interface CategoryStat {
  name: string;
  count: number;
}

@ComponentV2
struct BarItem {
  @Param label: string = '';
  @Param count: number = 0;
  @Param maxCount: number = 1;
  @Param barColor: string = '#4C7A3F';

  build() {
    Row({ space: 8 }) {
      Text(this.label)
        .fontSize(12)
        .fontColor('#66705F')
        .width(80)
        .textAlign(TextAlign.End)

      Row() {
        Row()
          .height(20)
          .width(`${Math.round((this.count / this.maxCount) * 100)}%`)
          .backgroundColor(this.barColor)
          .borderRadius(4)
      }
      .layoutWeight(1)
      .height(20)
      .backgroundColor('#E3EDDF')
      .borderRadius(4)

      Text(`${this.count}`)
        .fontSize(12)
        .fontColor('#232A20')
        .width(28)
    }
    .width('100%')
    .alignItems(VerticalAlign.Center)
  }
}

@Entry
@ComponentV2
struct StatsPage {
  @Local stats: CategoryStat[] = [
    { name: 'Beef', count: 29 },
    { name: 'Chicken', count: 24 },
    { name: 'Dessert', count: 21 },
    { name: 'Pasta', count: 18 },
    { name: 'Seafood', count: 15 },
    { name: 'Vegetarian', count: 13 },
    { name: 'Vegan', count: 11 },
    { name: 'Lamb', count: 10 },
    { name: 'Side', count: 9 },
    { name: 'Starter', count: 8 },
  ];

  private get maxCount(): number {
    return this.stats.reduce((max, s) => Math.max(max, s.count), 1);
  }

  private barColors: string[] = [
    '#4C7A3F', '#6B9E5E', '#5A8A74', '#3D6B5C', '#7AAF68',
    '#8BBF7A', '#4E7265', '#609B7F', '#3E5F4A', '#527A60',
  ];

  build() {
    Column() {
      Text('分类统计')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#232A20')
        .width('100%')
        .padding({ left: 16, top: 20, bottom: 4 })

      Text('各分类菜谱数量')
        .fontSize(13)
        .fontColor('#66705F')
        .width('100%')
        .padding({ left: 16, bottom: 16 })

      Scroll() {
        Column({ space: 12 }) {
          ForEach(this.stats, (item: CategoryStat, index: number) => {
            BarItem({
              label: item.name,
              count: item.count,
              maxCount: this.maxCount,
              barColor: this.barColors[index % this.barColors.length]
            })
          })
          Blank().height(32)
        }
        .padding({ left: 16, right: 16 })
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
