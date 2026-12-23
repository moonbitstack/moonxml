///|
test "moonxml formal laws" {
  assert_eq(@laws.clamp_dom_depth(-2), 0)
  assert_eq(@laws.clamp_dom_depth(999), 512)
  assert_eq(@laws.clamp_dom_depth(12), 12)
  assert_eq(@laws.remaining_attr_budget(3, 16), 13)
  assert_eq(@laws.child_count_non_negative(-4), 0)
  assert_eq(@laws.child_count_non_negative(7), 7)
}
