-- Grounded in frater (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fraterUnitCostWei : Nat := 1
def fraterMaxCap : Nat := 10000
def fraterDecimals : Nat := 9
inductive FraterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
