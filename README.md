```markdown
# Flutter_ChatUIClone

Một giao diện chat sạch và hiện đại xây dựng bằng Flutter. Mục tiêu của dự án này là mô phỏng các thành phần giao diện phổ biến của ứng dụng chat (danh sách tin nhắn, bong bóng tin nhắn, thanh nhập, avatar, trạng thái gửi/đọc, đính kèm, v.v.) dùng dữ liệu demo cục bộ — thuận tiện để làm mẫu, thử nghiệm UI hoặc tích hợp vào ứng dụng thực tế.

Repository: https://github.com/caoductam/Flutter_ChatUIClone.git

---

## Ảnh demo

Thay thế bằng ảnh/GIF của bạn (nếu có):
- assets/screenshots/screenshot-1.png
- assets/screenshots/screenshot-2.png

---

## Tính năng

- Danh sách tin nhắn với cuộn mượt và gom nhóm theo ngày
- Bong bóng tin nhắn cho cả phía gửi và nhận
- Tin nhắn văn bản, xem trước ảnh đính kèm và tin nhắn hệ thống
- Hiển thị trạng thái tin nhắn (gửi, đã gửi, đã đọc) và mô phỏng trạng thái đang gõ
- Thời gian tin nhắn và avatar người gửi
- Thanh nhập có trường văn bản, nút đính kèm và nút gửi
- Hỗ trợ theme sáng/tối
- Ví dụ lưu trữ tin nhắn cục bộ để minh họa (tuỳ chọn)

---

## Công nghệ & thư viện (gợi ý)

- Flutter (>= 3.0)
- Dart
- Một số package phổ biến (cập nhật theo project của bạn):
  - provider / riverpod / flutter_bloc (quản lý trạng thái)
  - cached_network_image (cache ảnh)
  - intl (định dạng ngày/giờ)
  - flutter_slidable (hành động trên tin nhắn)
  - url_launcher (mở link)
  - image_picker (chọn ảnh từ thiết bị)

Lưu ý: Mở file `pubspec.yaml` để xem danh sách packages chính xác của dự án.

---

## Yêu cầu (Prerequisites)

- Flutter SDK (stable channel) — khuyến nghị Flutter 3.x hoặc mới hơn  
- Dart (tương thích với phiên bản Flutter trên)  
- Android Studio / VS Code (hoặc Xcode cho iOS)  
- Git

---

## Cài đặt

1. Clone repository
```bash
git clone https://github.com/caoductam/Flutter_ChatUIClone.git
cd Flutter_ChatUIClone
```

2. Cài đặt dependencies
```bash
flutter pub get
```

3. Kiểm tra assets / fonts trong `pubspec.yaml` và cập nhật nếu cần:
```yaml
flutter:
  assets:
    - assets/images/
    - assets/screenshots/
  fonts:
    - family: YourFont
      fonts:
        - asset: fonts/YourFont-Regular.ttf
```

---

## Chạy ứng dụng

- Chạy trên thiết bị kết nối hoặc giả lập:
```bash
flutter run
```

- Chạy trên thiết bị cụ thể:
```bash
flutter run -d <device-id>
```

- Build release:
  - Android:
```bash
flutter build apk --release
```
  - iOS:
```bash
flutter build ios --release
```

---

## Sử dụng & Tích hợp backend

Ứng dụng hiện tại dùng dữ liệu mẫu để minh hoạ giao diện. Để tích hợp backend thực tế:
- Thay provider dữ liệu mẫu bằng nguồn dữ liệu của bạn (REST API, WebSocket, Firebase Realtime/Firestore).
- Đẩy/nhận event typing và trạng thái tin nhắn từ server để cập nhật UI realtime.
- Thêm xác thực (Auth), quản lý phiên người dùng và lưu trữ bền vững (local DB / cache) khi cần.

---

## Kiến trúc & cấu trúc thư mục (gợi ý)

- lib/
  - main.dart
  - app.dart
  - screens/
    - chat_screen.dart
  - widgets/
    - message_bubble.dart
    - message_list.dart
    - message_input.dart
    - typing_indicator.dart
  - models/
    - message.dart
    - user.dart
  - providers/ (hoặc blocs/controllers)
    - chat_provider.dart
  - utils/
    - date_utils.dart
    - constants.dart
- assets/
  - images/
  - screenshots/
- test/

Điều chỉnh theo kiến trúc bạn đang sử dụng (MVVM, BLoC, Provider, Riverpod...).

---

## Tùy chỉnh

- Theme: chỉnh màu và textStyle trong `theme.dart` hoặc `app.dart`.
- Mở rộng loại tin nhắn: thêm audio, video, location bằng cách mở rộng model Message và render UI tương ứng.
- Avatar: dùng `cached_network_image` cho ảnh online hoặc assets cho placeholder.

---

## Kiểm thử

- Thêm unit và widget tests trong thư mục `test/`.
- Chạy tests:
```bash
flutter test
```

---

## Đóng góp

Rất hoan nghênh mọi đóng góp:

1. Fork repository
2. Tạo nhánh mới: `git checkout -b feature/ten-features`
3. Commit thay đổi: `git commit -m "Mô tả thay đổi"`
4. Push nhánh: `git push origin feature/ten-features`
5. Tạo Pull Request mô tả chi tiết

Vui lòng tuân theo coding style hiện có và thêm test cho behavior mới.

---

## Hạn chế hiện tại

- Đây là demo UI, không có backend realtime production.
- Chưa có persist/đồng bộ offline-to-online mặc định.
- Khi tích hợp backend thực, cần bổ sung xác thực và phần bảo mật.

---

## License

Mã nguồn được cấp phép theo MIT License — xem file `LICENSE` để biết chi tiết.

---

## Liên hệ

Tác giả: caoductam  
Repository: https://github.com/caoductam/Flutter_ChatUIClone

```
