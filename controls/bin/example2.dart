int findLargest(List<int> nums) {
  if (nums.isEmpty) {
    throw ArgumentError("List is Empty");
  }
  int largest = nums[0];
  for (int i = 1; i < nums.length; i++) {
    if (nums[i] > largest) {
      largest = nums[i];
    }
  }
  return largest;
}

void main() { 
  // find largest numeber in the array
  List<int> nums = [10, 20, 50, 10, 5, 8];
  print(findLargest(nums));
}
