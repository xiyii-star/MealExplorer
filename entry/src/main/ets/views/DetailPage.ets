import { LoadingState, LoadState } from '../components/LoadingState';
import { fetchMealById, Ingredient, getIngredientThumbUrl } from '../services/MealService';

@ComponentV2
struct IngredientItem {
  @Param name: string = '';
  @Param measure: string = '';
  @Param thumbUrl: string = '';

  build() {
    Column({ space: 4 }) {
      if (this.thumbUrl !== '') {
        Image(this.thumbUrl)
          .width(48)
          .height(48)
          .borderRadius(10)
          .objectFit(ImageFit.Contain)
          .backgroundColor('#E3EDDF')
      } else {
        Column()
          .width(48)
          .height(48)
          .borderRadius(10)
          .backgroundColor('#E3EDDF')
      }
      Text(this.measure !== '' ? this.measure : ' ')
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

@ComponentV2
export struct DetailPage {
  @Param navStack: NavPathStack = new NavPathStack();
  @Param mealId: string = '';
  @Local loadState: LoadState = LoadState.Loading;
  @Local mealName: string = '';
  @Local category: string = '';
  @Local area: string = '';
  @Local instructions: string = '';
  @Local ingredients: Ingredient[] = [];
  @Local thumbUrl: string = '';

  aboutToAppear(): void {
    this.fetchDetail();
  }

  private async fetchDetail(): Promise<void> {
    if (!this.mealId) {
      this.loadState = LoadState.Empty;
      return;
    }
    this.loadState = LoadState.Loading;
    try {
      const detail = await fetchMealById(this.mealId);
      if (detail) {
        this.mealName = detail.name;
        this.category = detail.category;
        this.area = detail.area;
        this.instructions = detail.instructions;
        this.ingredients = detail.ingredients;
        this.thumbUrl = detail.thumb;
        this.loadState = LoadState.Success;
      } else {
        this.loadState = LoadState.Empty;
      }
    } catch (e) {
      this.loadState = LoadState.Error;
    }
  }

  build() {
    NavDestination() {
      if (this.loadState !== LoadState.Success) {
        Column() {
          LoadingState({
            state: this.loadState,
            onRetry: () => {
              this.fetchDetail();
            }
          })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#F7F8F5')
      } else {
        Column() {
          if (this.thumbUrl !== '') {
            Image(this.thumbUrl)
              .width('100%')
              .height(260)
              .objectFit(ImageFit.Cover)
          } else {
            Column()
              .width('100%')
              .height(260)
              .backgroundColor('#C8DCC2')
          }

          Scroll() {
            Column({ space: 16 }) {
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
              .width('100%')

              Text('食材')
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor('#232A20')
                .width('100%')

              Grid() {
                ForEach(this.ingredients, (item: Ingredient) => {
                  GridItem() {
                    IngredientItem({
                      name: item.name,
                      measure: item.measure,
                      thumbUrl: getIngredientThumbUrl(item.name)
                    })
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
    .title(this.mealName !== '' ? this.mealName : '菜谱详情')
    .backgroundColor('#F7F8F5')
  }
}
