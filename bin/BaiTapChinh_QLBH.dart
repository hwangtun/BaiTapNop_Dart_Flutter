import 'dart:io';

void main() {
  stdout.write('Nhập tên sản phẩm: ');
  String tenSanPham = stdin.readLineSync() ?? '';

  stdout.write('Nhập số lượng mua: ');
  int? soLuong = int.tryParse(stdin.readLineSync() ?? '');
  if (soLuong == null || soLuong <= 0) {
    print('Số lượng không hợp lệ.');
    return;
  }

  stdout.write('Nhập đơn giá: ');
  double? donGia = double.tryParse(stdin.readLineSync() ?? '');
  if (donGia == null || donGia <= 0) {
    print('Đơn giá không hợp lệ.');
    return;
  }

  double thanhTien = soLuong * donGia;
  double giamGia = 0.0;

  if (thanhTien >= 1000000) {
    giamGia = thanhTien * 0.10;
  } else if (thanhTien >= 500000) {
    giamGia = thanhTien * 0.05;
  }

  double tienSauGiam = thanhTien - giamGia;
  double thueVAT = tienSauGiam * 0.08;
  double tongThanhToan = tienSauGiam + thueVAT;

  print('\n------ HÓA ĐƠN ------');
  print('Tên sản phẩm: $tenSanPham');
  print('Số lượng: $soLuong');
  print('Đơn giá: $donGia');
  print('Thành tiền: $thanhTien');
  print('Giảm giá: $giamGia');
  print('Thuế VAT (8%): $thueVAT');
  print('Tổng thanh toán: $tongThanhToan');
}