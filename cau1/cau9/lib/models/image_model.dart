class ImageModel {
  final String url;
  final String title;

  const ImageModel({required this.url, required this.title});

  static List<ImageModel> getSampleImages() {
    return const [
      ImageModel(
        url: 'https://picsum.photos/id/10/800/600',
        title: 'Hình 1 - Thiên nhiên',
      ),
      ImageModel(
        url: 'https://picsum.photos/id/20/800/600',
        title: 'Hình 2 - Phong cảnh',
      ),
      ImageModel(
        url: 'https://picsum.photos/id/30/800/600',
        title: 'Hình 3 - Kiến trúc',
      ),
    ];
  }
}