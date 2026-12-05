@ComponentV2
export struct CategoryChip {
  @Param label: string = '';
  @Param selected: boolean = false;
  @Param onTap: (label: string) => void = (_: string) => {};

  build() {
    Text(this.label)
      .fontSize(13)
      .fontColor(this.selected ? '#FFFFFF' : '#232A20')
      .backgroundColor(this.selected ? '#4C7A3F' : '#FFFFFF')
      .padding({ left: 16, right: 16, top: 8, bottom: 8 })
      .borderRadius(20)
      .onClick(() => {
        this.onTap(this.label);
      })
  }
}
