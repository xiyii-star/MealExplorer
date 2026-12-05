import { CategoryChip } from '../components/CategoryChip';
import { MealCard } from '../components/MealCard';
import { LoadingState, LoadState } from '../components/LoadingState';

interface MockMeal {
  id: string;
  name: string;
  category: string;
}

// ---- 详情页目标页面 ----
@ComponentV2
struct DetailDestination {
  @Param navStack: NavPathStack = new NavPathStack();
  @Param mealId: string = '';

  build() {
    NavDestination() {
      Column() {
        Column()
          .width('100%')
          .height(260)
          .backgroundColor('#C8DCC2')

        Text('详情页内容将在阶段5接入网络后完善')
          .fontSize(14)
          .fontColor('#66705F')
          .margin({ top: 24 })
          .width('100%')
          .textAlign(TextAlign.Center)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F7F8F5')
    }
    .title('菜谱详情')
    .backgroundColor('#F7F8F5')
  }
}

// ---- 统计页目标页面 ----
@ComponentV2
struct StatsDestination {
  @Param navStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Text('统计页内容将在阶段5接入网络后完善')
        .fontSize(14)
        .fontColor('#66705F')
        .margin({ top: 32 })
        .width('100%')
        .textAlign(TextAlign.Center)
    }
    .title('分类统计')
    .backgroundColor('#F7F8F5')
  }
}

// ---- 首页 ----
@Entry
@ComponentV2
struct Index {
  @Local navStack: NavPathStack = new NavPathStack();
  @Local currentCategory: string = '牛肉';
  @Local randomMealName: string = '印尼牛肉仁当';
  @Local randomCategory: string = '牛肉 · 马来西亚';
  @Local listState: LoadState = LoadState.Success;
  @Local activeTab: number = 0;

  private categories: string[] = [
    '牛肉', '鸡肉', '甜点', '羊肉', '意面', '海鲜', '素食', '纯素'
  ];

  private allMeals: MockMeal[] = [
    { id: '52772', name: '印尼牛肉仁当', category: '牛肉' },
    { id: '52771', name: '马沙曼咖喱牛肉', category: '牛肉' },
    { id: '52770', name: '香料肉丸', category: '牛肉' },
    { id: '52769', name: '惠灵顿牛排', category: '牛肉' },
    { id: '52768', name: '辣椒肉酱', category: '牛肉' },
    { id: '52767', name: '牛肉拉面', category: '牛肉' },
  ];

  @Builder
  NavDestBuilder(name: string) {
    if (name === 'DetailPage') {
      DetailDestination({ navStack: this.navStack })
    } else if (name === 'StatsPage') {
      StatsDestination({ navStack: this.navStack })
    }
  }

  @Builder
  RandomCard() {
    Column({ space: 8 }) {
      Row({ space: 12 }) {
        Column()
          .width(80)
          .height(80)
          .borderRadius(12)
          .backgroundColor('#E3EDDF')

        Column({ space: 4 }) {
          Text('随机推荐')
            .fontSize(12)
            .fontColor('#66705F')
          Text(this.randomMealName)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#232A20')
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          Text(this.randomCategory)
            .fontSize(12)
            .fontColor('#66705F')
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')
      .onClick(() => {
        this.navStack.pushPath({ name: 'DetailPage', param: this.allMeals[0].id });
      })

      Button('换一个食谱')
        .width('100%')
        .height(40)
        .backgroundColor('#4C7A3F')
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
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
    .width('100%')
    .shadow({ radius: 4, color: '#0D000000', offsetY: 2 })
  }

  @Builder
  HomeContent() {
    Scroll() {
      Column({ space: 16 }) {
        Text('MealExplorer')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .fontColor('#232A20')
          .width('100%')
          .margin({ top: 20 })

        this.RandomCard()

        Text('分类浏览')
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#232A20')
          .width('100%')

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

        Text(`${this.currentCategory} 菜谱`)
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#232A20')
          .width('100%')

        if (this.listState !== LoadState.Success) {
          LoadingState({
            state: this.listState,
            onRetry: () => {
              this.listState = LoadState.Success;
            }
          })
        } else {
          Grid() {
            ForEach(this.allMeals, (meal: MockMeal) => {
              GridItem() {
                MealCard({
                  mealName: meal.name,
                  category: meal.category,
                  onTap: () => {
                    this.navStack.pushPath({ name: 'DetailPage', param: meal.id });
                  }
                })
              }
            })
          }
          .columnsTemplate('1fr 1fr')
          .columnsGap(12)
          .rowsGap(12)
          .width('100%')
        }

        Blank().height(16)
      }
      .padding({ left: 16, right: 16 })
      .width('100%')
    }
    .layoutWeight(1)
    .scrollBar(BarState.Off)
  }

  @Builder
  StatsContent() {
    Column({ space: 16 }) {
      Text('分类统计')
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .fontColor('#232A20')
        .width('100%')
        .margin({ top: 20 })

      Button('查看完整统计图')
        .height(44)
        .backgroundColor('#4C7A3F')
        .fontColor('#FFFFFF')
        .borderRadius(12)
        .onClick(() => {
          this.navStack.pushPath({ name: 'StatsPage' });
        })
    }
    .padding({ left: 16, right: 16 })
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  BottomNav() {
    Row() {
      Column({ space: 4 }) {
        Text('🍽')
          .fontSize(20)
        Text('首页')
          .fontSize(11)
          .fontColor(this.activeTab === 0 ? '#4C7A3F' : '#66705F')
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Center)
      .onClick(() => { this.activeTab = 0; })

      Column({ space: 4 }) {
        Text('📊')
          .fontSize(20)
        Text('统计')
          .fontSize(11)
          .fontColor(this.activeTab === 1 ? '#4C7A3F' : '#66705F')
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Center)
      .onClick(() => { this.activeTab = 1; })
    }
    .width('100%')
    .height(60)
    .backgroundColor('#FFFFFF')
    .padding({ bottom: 4 })
  }

  build() {
    Navigation(this.navStack) {
      Column() {
        if (this.activeTab === 0) {
          this.HomeContent()
        } else {
          this.StatsContent()
        }
        this.BottomNav()
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F7F8F5')
    }
    .navDestination(this.NavDestBuilder)
    .hideTitleBar(true)
    .hideToolBar(true)
    .mode(NavigationMode.Stack)
  }
}
