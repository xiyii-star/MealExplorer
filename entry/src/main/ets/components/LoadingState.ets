export enum LoadState {
  Loading,
  Empty,
  Error,
  Success
}

@ComponentV2
export struct LoadingState {
  @Param state: LoadState = LoadState.Loading;
  @Param message: string = '';
  @Param onRetry: () => void = () => {};

  build() {
    Column({ space: 12 }) {
      if (this.state === LoadState.Loading) {
        LoadingProgress()
          .width(36)
          .height(36)
          .color('#4C7A3F')
        Text(this.message !== '' ? this.message : '正在加载…')
          .fontSize(14)
          .fontColor('#66705F')
      } else if (this.state === LoadState.Empty) {
        Text('🍽')
          .fontSize(32)
        Text(this.message !== '' ? this.message : '暂无菜谱数据')
          .fontSize(14)
          .fontColor('#66705F')
      } else if (this.state === LoadState.Error) {
        Text('⚠️')
          .fontSize(28)
        Text(this.message !== '' ? this.message : '网络请求失败，请稍后重试')
          .fontSize(14)
          .fontColor('#B3261E')
        Button('重新加载')
          .fontSize(13)
          .height(34)
          .padding({ left: 16, right: 16 })
          .backgroundColor('#4C7A3F')
          .fontColor('#FFFFFF')
          .borderRadius(10)
          .onClick(() => {
            this.onRetry();
          })
      }
    }
    .width('100%')
    .padding(32)
    .justifyContent(FlexAlign.Center)
  }
}
