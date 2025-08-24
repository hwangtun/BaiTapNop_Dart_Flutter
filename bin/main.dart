
import 'dart:io';
import 'dart:math';
void main() {
    // stdout.write('Nhập điểm Toán: ');
    // var diemToan = stdin.readLineSync();
    // stdout.write('Nhập điểm Lý: ');
    // var diemLy = stdin.readLineSync();
    // stdout.write('Nhập điểm Hóa: ');
    // var diemHoa = stdin.readLineSync();
  
    // if (diemToan != null && diemLy != null && diemHoa != null) {
    //   var diemToanDouble = double.tryParse(diemToan) ?? 0.0;
    //   var diemLyDouble = double.tryParse(diemLy) ?? 0.0;
    //   var diemHoaDouble = double.tryParse(diemHoa) ?? 0.0;
  
    //   var diemtrungBinh = (diemToanDouble + diemLyDouble + diemHoaDouble) / 3;
    //   var xepLoai = '';
    //   if (diemtrungBinh >= 8) {
    //     xepLoai = 'Giỏi';
    //   } else if (diemtrungBinh >= 6.5) {
    //     xepLoai = 'Khá';
    //   } else if (diemtrungBinh >= 5) {
    //     xepLoai = 'Trung bình';
    //   } else {
    //     xepLoai = 'Yếu';
    //   }
    //   print('Điểm trung bình: $diemtrungBinh');
    //   print('Xếp loại: $xepLoai');
    // } else {
    //   print('Vui lòng nhập đầy đủ điểm.');
    // }
  // List<int> nums = [1,2,3,4,5,6,7,8,9,10];
  // print(nums);
  // //Ví dụ về map
  // Map<String, int> ages = {
  //   'Alice': 30,
  //   'Bob': 25,
  //   'Charlie': 35,
  // };
  // print(ages);
  
  // int giaiThua = 1;
  // for (var i = 1; i <= n; i++) {
  //   giaiThua *= i;
  // }
  // print('Giai thừa của $n là: $giaiThua');
  // print( 'Tổng của mảng là: $sum');
  //đếm số chẵn lẻ từ 1 đến n
  // int demChan = 0;
  // int demLe = 0;
  // while (n! > 0) {
  //   if (n % 2 == 0) {
  //     demChan++;
  //   } else {
  //     demLe++;
  //   }
  //   n--;
  // }
  // print('Số lượng số chẵn: $demChan');
  // print('Số lượng số lẻ: $demLe')
  stdout.write('Nhập số : ');
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n < 0) {
    print('Giá trị nhập vào không hợp lệ.');
    return;
  }
  if (isPrime(n)) {
    print('$n là số nguyên tố.');
  } else {
    print('$n không phải là số nguyên tố.');
  }
}

bool isPrime(int n) {
  if (n <= 1) return false;
  for (int i = 2; i <= sqrt(n); i++) {  
    if (n % i == 0) return false;
  }
  return true;
}
