extension StringX on String {
  bool get isHttp => startsWith('http');
  bool get isRemote => isHttp;
}
