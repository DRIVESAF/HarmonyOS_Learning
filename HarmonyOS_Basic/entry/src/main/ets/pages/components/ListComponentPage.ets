import { util } from '@kit.ArkTS';

class Contact {
  key: string = util.generateRandomUUID(true);
  name: string;
  icon: Resource;

  constructor(name: string, icon: Resource) {
    this.name = name;
    this.icon = icon;
  }
}

export class ContactsGroup {
  title: string = '';
  contacts: Array<Contact> | null = null;
  key: string = "";
}

export class ContactsGroupDataSource implements IDataSource {
  private list: ContactsGroup[] = [];

  constructor(list: ContactsGroup[]) {
    this.list = list;
  }

  totalCount(): number {
    return this.list.length;
  }

  getData(index: number): ContactsGroup {
    return this.list[index];
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    // 在实际应用中，这里应该注册数据变化监听器
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    // 在实际应用中，这里应该取消注册数据变化监听器
  }
}

export let contactsGroups: ContactsGroup[] = [
  {
    title: 'A',
    contacts: [
      new Contact('艾佳', $r('app.media.cat')),
      new Contact('安安', $r('app.media.cat')),
      new Contact('Angela', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'B',
    contacts: [
      new Contact('白叶', $r('app.media.cat')),
      new Contact('伯明', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'C',
    contacts: [
      new Contact('陈明', $r('app.media.cat')),
      new Contact('程心', $r('app.media.cat')),
      new Contact('蔡徐', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'D',
    contacts: [
      new Contact('丁一', $r('app.media.cat')),
      new Contact('董小姐', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'F',
    contacts: [
      new Contact('方方', $r('app.media.cat')),
      new Contact('冯导', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'L',
    contacts: [
      new Contact('李华', $r('app.media.cat')),
      new Contact('刘明', $r('app.media.cat')),
      new Contact('Lucy', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'W',
    contacts: [
      new Contact('王五', $r('app.media.cat')),
      new Contact('吴先生', $r('app.media.cat')),
      new Contact('魏小姐', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup,
  {
    title: 'Z',
    contacts: [
      new Contact('张三', $r('app.media.cat')),
      new Contact('赵四', $r('app.media.cat')),
      new Contact('郑王', $r('app.media.cat')),
    ],
    key: util.generateRandomUUID(true)
  } as ContactsGroup
];

export let contactsGroupsDataSource: ContactsGroupDataSource = new ContactsGroupDataSource(contactsGroups);

@Entry
@Component
struct ContactsList {
  @State currentIndex: number = 0;

  private scroller: Scroller = new Scroller();

  // 字母索引器组件
  @Builder alphabetIndexer() {
    Column() {
      ForEach(['A', 'B', 'C', 'D', 'F', 'L', 'W', 'Z'], (item: string) => {
        Text(item)
          .fontSize(14)
          .fontColor(this.currentIndex === ['A', 'B', 'C', 'D', 'F', 'L', 'W', 'Z'].indexOf(item) ? '#007DFF' : '#666666')
          .margin({ top: 2, bottom: 2 })
          .onClick(() => {
            // 点击字母跳转到对应分组
            let index = contactsGroups.findIndex(group => group.title === item);
            if (index !== -1) {
              this.currentIndex = index;
              this.scroller.scrollToIndex(index);
            }
          })
      })
    }
    .padding(3)
    .margin({ right: 5 })
    .backgroundColor('#f5f5f5')
    .borderRadius(15)
  }

  // 列表分组的头部组件
  @Builder itemHead(text: string) {
    Text(text)
      .fontSize(20)
      .fontWeight(FontWeight.Bold)
      .backgroundColor('#fff1f3f5')
      .width('100%')
      .padding(15)
  }

  build() {
    Row() {
      // 联系人列表
      List({ space: 10, scroller: this.scroller }) {
        LazyForEach(contactsGroupsDataSource, (itemGroup: ContactsGroup, index: number) => {
          ListItemGroup({ header: this.itemHead(itemGroup.title) }) {
            if (itemGroup.contacts) {
              ForEach(itemGroup.contacts, (item: Contact) => {
                ListItem() {
                  Row() {
                    Image(item.icon)
                      .width(50)
                      .height(50)
                      .borderRadius(25)
                      .margin({ right: 15 })

                    Text(item.name)
                      .fontSize(18)
                      .fontWeight(FontWeight.Medium)
                  }
                  .width('100%')
                  .padding(15)
                }
                .onClick(() => {
                  // 修复了这里的比较错误，现在只是简单地打印联系人名称
                  console.log('Clicked on contact: ' + item.name);
                })
              }, (item: Contact) => item.key)
            }
          }
        }, (itemGroup: ContactsGroup) => itemGroup.key)
      }
      .sticky(StickyStyle.Header)
      .width('93%')
      .onScrollIndex((firstIndex: number) => {
        this.currentIndex = firstIndex;
      })

      // 字母索引器
      this.alphabetIndexer()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#ffffff')
  }
}