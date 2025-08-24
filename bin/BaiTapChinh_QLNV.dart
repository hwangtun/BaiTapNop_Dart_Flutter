import 'dart:io';

void main() {
  stdout.write('Nhập họ tên nhân viên: ');
  String hoTen = stdin.readLineSync() ?? '';

  stdout.write('Nhập số giờ làm việc: ');
  double? soGio = double.tryParse(stdin.readLineSync() ?? '');
  if (soGio == null || soGio <= 0) {
    print('Số giờ làm việc không hợp lệ.');
    return;
  }

  stdout.write('Nhập lương mỗi giờ: ');
  double? luongMoiGio = double.tryParse(stdin.readLineSync() ?? '');
  if (luongMoiGio == null || luongMoiGio <= 0) {
    print('Lương mỗi giờ không hợp lệ.');
    return;
  }

  double tongLuong = soGio * luongMoiGio;

  // Phụ cấp nếu làm hơn 40 giờ
  if (soGio > 40) {
    tongLuong += tongLuong * 0.2;
  }

  double thueThuNhap = 0.0;
  if (tongLuong > 10000000) {
    thueThuNhap = tongLuong * 0.10;
  } else if (tongLuong >= 7000000) {
    thueThuNhap = tongLuong * 0.05;
  }

  double luongThucLanh = tongLuong - thueThuNhap;

  print('\n------ THÔNG TIN NHÂN VIÊN ------');
  print('Họ tên: $hoTen');
  print('Tổng lương trước thuế: $tongLuong');
  print('Thuế thu nhập: $thueThuNhap');
  print('Lương thực lãnh: $luongThucLanh');
  }