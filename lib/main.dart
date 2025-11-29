import 'package:flutter/material.dart';

void main() {
  runApp(MiCardApp());
}

class MiCardApp extends StatelessWidget {
  // Định nghĩa bảng màu mới để dễ quản lý
  final Color primaryColor = const Color.fromARGB(255, 155, 41, 155); // Màu nền chính đậm đà
  final Color accentColor = Colors.indigo.shade100;  // Màu phụ cho text phụ
  final Color iconColor = Colors.indigo;             // Màu cho các icon

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Sử dụng màu chủ đạo mới
        backgroundColor: primaryColor,
        body: SafeArea(
          child: Center( // Dùng Center để căn giữa toàn bộ nội dung
            child: SingleChildScrollView( // Thêm scroll đề phòng màn hình nhỏ bị tràn
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Tạo viền cho Avatar
                  CircleAvatar(
                    radius: 53.0, // Bán kính lớn hơn avatar ảnh một chút để làm viền
                    backgroundColor: Colors.white, // Màu viền trắng
                    child: CircleAvatar(
                      radius: 50.0,
                      // LƯU Ý: Đảm bảo bạn có file ảnh này trong thư mục assets của bạn
                      backgroundImage: AssetImage('assets/images/bien4_f.jpg'),
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Text(
                    'Trần Đình Quang', // Tên mới
                    style: TextStyle(
                      // LƯU Ý: Đảm bảo font Pacifico đã được khai báo trong pubspec.yaml
                      fontFamily: 'Pacifico',
                      fontSize: 40.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'MOBILE DEVELOPER', // Viết hoa trông chuyên nghiệp hơn
                    style: TextStyle(
                      // LƯU Ý: Đảm bảo font Source Sans Pro đã được khai báo
                      fontFamily: 'Source Sans Pro',
                      color: accentColor, // Dùng màu phụ mới
                      fontSize: 18.0,
                      letterSpacing: 2.5, // Giãn cách chữ rộng hơn
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                    width: 150.0,
                    child: Divider(
                      color: accentColor, // Màu đường kẻ đồng bộ
                      thickness: 1.0, // Làm đường kẻ mảnh hơn một chút
                    ),
                  ),
                  // Thẻ chứa số điện thoại
                  Card(
                    elevation: 5.0, // Thêm đổ bóng tạo chiều sâu
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0), // Bo tròn góc thẻ
                    ),
                    margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                    child: ListTile(
                      leading: Icon(
                        Icons.phone,
                        color: iconColor, // Màu icon mới
                        size: 28.0,
                      ),
                      title: Text(
                        '0918011705', // Số điện thoại mới
                        style: TextStyle(
                          color: Colors.grey.shade900,
                          fontFamily: 'Source Sans Pro',
                          fontSize: 20.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  // Thẻ chứa Email
                  Card(
                    elevation: 5.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                    child: ListTile(
                      leading: Icon(
                        Icons.email,
                        color: iconColor, // Màu icon mới
                        size: 28.0,
                      ),
                      title: Text(
                        'quangtd.23ite@vku.udn.vn', // Email mới
                        style: TextStyle(
                          fontSize: 18.0, // Giảm size một chút để vừa vặn hơn nếu mail dài
                          color: Colors.grey.shade900,
                          fontFamily: 'Source Sans Pro',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                   SizedBox(height: 20.0), // Khoảng cách dưới cùng
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}