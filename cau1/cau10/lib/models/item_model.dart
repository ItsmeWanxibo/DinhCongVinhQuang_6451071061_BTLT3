class ItemModel {
  final String id;
  final String title;
  final String subtitle;

  const ItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
  });

  static List<ItemModel> getSampleItems() {
    return const [
      ItemModel(id: '1', title: 'Item 1', subtitle: 'Kéo sang trái để xóa'),
      ItemModel(id: '2', title: 'Item 2', subtitle: 'Kéo sang trái để xóa'),
      ItemModel(id: '3', title: 'Item 3', subtitle: 'Kéo sang trái để xóa'),
      ItemModel(id: '4', title: 'Item 4', subtitle: 'Kéo sang trái để xóa'),
    ];
  }
}