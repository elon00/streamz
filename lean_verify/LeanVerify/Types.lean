-- Grounded in streamz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def streamzUnitCostWei : Nat := 1
def streamzMaxCap : Nat := 10000
def streamzDecimals : Nat := 9
inductive StreamzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
