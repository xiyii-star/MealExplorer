import { MealCard } from '../components/MealCard';
import { CategoryChip } from '../components/CategoryChip';
import { LoadingState, LoadState } from '../components/LoadingState';

interface MockMeal {
  id: string;
  name: string;
  category: string;
}

@Entry
@ComponentV2
struct Index {
  @Local currentCategory: string = '牛肉';
  @Local randomMealName: string = '印尼牛肉仁当';
  @Local randomCategory: string = '牛肉 · 马来西亚';
  @Local listState: LoadState = LoadState.Success;

  private categories: string[] = [
    '牛肉', '鸡肉', '甜点', '羊肉', '意面', '海鲜', '素食', '纯素'
  ];

  private allMeals: MockMeal[] = [
    { id: '1', name: '印尼牛肉仁当', category: '牛肉' },
    { id: '2', name: '马沙曼咖喱牛肉', category: '牛肉' },
    { id: '3', name: '香料肉丸', category: '牛肉' },
    { id: '4', name: '惠灵顿牛排', category: '牛肉' },
    { id: '5', name: '辣椒肉酱', category: '牛肉' },
    { id: '6', name: '牛肉拉面', category: '牛肉' },
  ];

  private get filteredMeals(): MockMeal[] {
    return this.allMeals;
  }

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
          Text(this.randomCategory)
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
          const idx = Math.floor(Math.random() * this.allMeals.length);
          this.randomMealName = this.allMeals[idx].name;
          this.randomCategory = this.allMeals[idx].category + ' · 随机';
        })
    }
    .padding(16)
    .backgroundColor($r('app.color.surface'))
    .borderRadius(16)
    .width('100%')
    .shadow({ radius: 4, color: '#0D000000', offsetY: 2 })
  }

  @Builder
  CategoryRow() {
    List({ space: 8 }) {
      ForEach(this.categories, (cat: string) => {
        ListItem() {
          CategoryChip({
            label: cat,
            selected: this.currentCategory === cat,
            onTap: (label: string) => {
              this.currentCategory = label;
            }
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
  MealGridContent() {
    if (this.listState !== LoadState.Success) {
      LoadingState({
        state: this.listState,
        onRetry: () => {
          this.listState = LoadState.Success;
        }
      })
    } else {
      Grid() {
        ForEach(this.filteredMeals, (meal: MockMeal) => {
          GridItem() {
            MealCard({
              mealName: meal.name,
              category: meal.category,
              onTap: () => {}
            })
          }
        })
      }
      .columnsTemplate('1fr 1fr')
      .columnsGap(12)
      .rowsGap(12)
      .width('100%')
    }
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

          this.CategoryRow()

          Text(`${this.currentCategory} 菜谱`)
            .fontSize(15)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.text_primary'))
            .width('100%')

          this.MealGridContent()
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
