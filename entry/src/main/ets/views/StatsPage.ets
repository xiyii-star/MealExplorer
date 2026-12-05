import { LoadingState, LoadState } from '../components/LoadingState';
import { fetchCategoryMealCounts } from '../services/MealService';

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

@ComponentV2
export struct StatsPage {
  @Param navStack: NavPathStack = new NavPathStack();
  @Local loadState: LoadState = LoadState.Loading;
  @Local stats: CategoryStat[] = [];

  private displayNames: string[] = [
    '牛肉', '鸡肉', '甜点', '羊肉', '意面', '海鲜', '素食', '纯素', '配菜', '开胃菜'
  ];
  private apiNames: string[] = [
    'Beef', 'Chicken', 'Dessert', 'Lamb', 'Pasta', 'Seafood', 'Vegetarian', 'Vegan', 'Side', 'Starter'
  ];
  private barColors: string[] = [
    '#4C7A3F', '#6B9E5E', '#5A8A74', '#3D6B5C', '#7AAF68',
    '#8BBF7A', '#4E7265', '#609B7F', '#3E5F4A', '#527A60',
  ];

  aboutToAppear(): void {
    this.loadStats();
  }

  private async loadStats(): Promise<void> {
    this.loadState = LoadState.Loading;
    try {
      const counts = await fetchCategoryMealCounts(this.apiNames);
      const built: CategoryStat[] = [];
      for (let i = 0; i < this.displayNames.length; i++) {
        const item: CategoryStat = { name: this.displayNames[i], count: counts.get(this.apiNames[i]) ?? 0 };
        built.push(item);
      }
      this.stats = built;
      this.loadState = LoadState.Success;
    } catch (e) {
      this.loadState = LoadState.Error;
    }
  }

  private get maxCount(): number {
    let max = 1;
    for (const s of this.stats) {
      if (s.count > max) {
        max = s.count;
      }
    }
    return max;
  }

  build() {
    NavDestination() {
      if (this.loadState !== LoadState.Success) {
        Column() {
          LoadingState({
            state: this.loadState,
            onRetry: () => {
              this.loadStats();
            }
          })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#F7F8F5')
      } else {
        Scroll() {
          Column({ space: 12 }) {
            Text('各分类菜谱数量统计')
              .fontSize(13)
              .fontColor('#66705F')
              .width('100%')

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
          .padding({ left: 16, right: 16, top: 16 })
          .width('100%')
        }
        .scrollBar(BarState.Off)
        .width('100%')
        .height('100%')
        .backgroundColor('#F7F8F5')
      }
    }
    .title('分类统计')
    .backgroundColor('#F7F8F5')
  }
}

