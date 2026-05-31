DENOM: constant(uint256) = 1_000_000_000_000

def apply(x: uint256, numerator: uint256) -> Fee:
  fee      : uint256 = (x * numerator) / DENOM
  fee_     : uint256 = fee     if fee <= x else x
  remaining: uint256 = x - fee_
  return Fee({x: x, fee: fee_, remaining: remaining})