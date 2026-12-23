///|
pub fn clamp_dom_depth(
  depth : Int32,
) -> Int32 where {
  proof_ensure: r => valid_dom_depth(r),
} {
  if depth < 0 {
    0
  } else if depth > 512 {
    512
  } else {
    depth
  }
}

///|
pub fn remaining_attr_budget(
  used : Int32,
  limit : Int32,
) -> Int32 where {
  proof_require: used >= 0 && limit >= 0 && used <= limit,
  proof_ensure: r => r >= 0 && used + r == limit,
} {
  limit - used
}

///|
pub fn child_count_non_negative(
  count : Int32,
) -> Int32 where {
  proof_ensure: r => r >= 0,
} {
  if count < 0 {
    0
  } else {
    count
  }
}
