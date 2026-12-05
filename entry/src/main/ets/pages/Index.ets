import { CategoryChip } from '../components/CategoryChip';
import { MealCard } from '../components/MealCard';
import { LoadingState, LoadState } from '../components/LoadingState';
import { DetailPage } from '../views/DetailPage';
import { StatsPage } from '../views/StatsPage';
import {
  fetchMealsByArea,
  fetchRandomMeal,
  areaEmojiChar,
  areaNameCN,
  MealSummary,
  MealDetail
} from '../services/MealService';

@Entry
@ComponentV2
struct Index {
  @Local navStack: NavPathStack = new NavPathStack();
  @Local currentArea: string = '中国菜';
  @Local randomMealName: string = '正在加载…';
  @Local randomCategory: string = '';
  @Local randomMealId: string = '';
  @Local randomThumbUrl: string = '';
  @Local listState: LoadState = LoadState.Loading;
  @Local meals: MealSummary[] = [];
  @Local activeTab: number = 0;

  private areas: string[] = [
    '中国菜', '日本菜', '韩国菜', '印度菜', '泰国菜', '越南菜', '美国菜', '意大利菜'
  ];
  private apiAreas: string[] = [
    'Chinese', 'Japanese', 'Korean', 'Indian', 'Thai', 'Vietnamese', 'American', 'Italian'
  ];

  aboutToAppear(): void {
    this.loadRandom();
    this.loadMeals(0);
  }

  private async loadRandom(): Promise<void> {
    try {
      const meal: MealDetail | null = await fetchRandomMeal();
      if (meal) {
        this.randomMealName = meal.name;
        this.randomCategory = `${areaNameCN(meal.category)} · ${areaNameCN(meal.area)}`;
        this.randomMealId = meal.id;
        this.randomThumbUrl = meal.thumb;
      }
    } catch (e) {
      this.randomMealName = '加载失败';
    }
  }

  private async loadMeals(areaIndex: number): Promise<void> {
    this.listState = LoadState.Loading;
    this.meals = [];
    try {
      const list = await fetchMealsByArea(this.apiAreas[areaIndex]);
      if (list.length === 0) {
        this.listState = LoadState.Empty;
      } else {
        this.meals = list;
        this.listState = LoadState.Success;
      }
    } catch (e) {
      this.listState = LoadState.Error;
    }
  }

  @Builder
  NavDestBuilder(name: string, param: Object) {
    if (name === 'DetailPage') {
      DetailPage({ navStack: this.navStack, mealId: param as string })
    } else if (name === 'StatsPage') {
      StatsPage({ navStack: this.navStack })
    }
  }

  @Builder
  RandomCard() {
    Column({ space: 8 }) {
      Row({ space: 12 }) {
        Stack({ alignContent: Alignment.Center }) {
          Column()
            .width(80)
            .height(80)
            .borderRadius(12)
            .backgroundColor('#E3EDDF')

          if (this.randomThumbUrl !== '') {
            Image(this.randomThumbUrl)
              .width(80)
              .height(80)
              .borderRadius(12)
              .objectFit(ImageFit.Cover)
          } else {
            Text('🍽')
              .fontSize(36)
          }
        }
        .width(80)
        .height(80)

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
        if (this.randomMealId) {
          this.navStack.pushPath({ name: 'DetailPage', param: this.randomMealId });
        }
      })

      Button('换一个食谱')
        .width('100%')
        .height(40)
        .backgroundColor('#4C7A3F')
        .fontColor('#FFFFFF')
        .fontSize(14)
        .borderRadius(10)
        .onClick(() => {
          this.loadRandom();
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

        Text('按菜系浏览')
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#232A20')
          .width('100%')

        List({ space: 8 }) {
          ForEach(this.areas, (area: string, index: number) => {
            ListItem() {
              CategoryChip({
                label: area,
                selected: this.currentArea === area,
                onTap: (label: string) => {
                  this.currentArea = label;
                  this.loadMeals(index);
                }
              })
            }
          })
        }
        .listDirection(Axis.Horizontal)
        .scrollBar(BarState.Off)
        .height(40)
        .width('100%')

        Text(`${this.currentArea}菜谱`)
          .fontSize(15)
          .fontWeight(FontWeight.Medium)
          .fontColor('#232A20')
          .width('100%')

        if (this.listState !== LoadState.Success) {
          LoadingState({
            state: this.listState,
            onRetry: () => {
              const idx = this.areas.indexOf(this.currentArea);
              this.loadMeals(idx >= 0 ? idx : 0);
            }
          })
        } else {
          Grid() {
            ForEach(this.meals, (meal: MealSummary, index: number) => {
              GridItem() {
                MealCard({
                  mealName: meal.name,
                  category: areaNameCN(meal.category),
                  thumbUrl: meal.thumb,
                  areaEmoji: areaEmojiChar(this.apiAreas[index % this.apiAreas.length]),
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
