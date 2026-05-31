def utilization(reserves: uint256, interest: uint256) -> uint256:
    return 0 if (reserves == 0 or interest == 0) else (interest / (reserves / 100_000))

...

def scale(fee: uint256, utilization: uint256) -> uint256:
    return (fee * utilization) / 100_000