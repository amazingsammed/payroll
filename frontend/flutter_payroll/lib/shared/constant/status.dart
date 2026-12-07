String getStatus(int num) {
  switch (num) {
    case 0:
      return "InActive";
    case 1:
      return "Active";
    case 2:
      return "Deleted";
    case 3:
      return "Invalid";
    default:
      return "Error";
  }
}
