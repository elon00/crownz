-- Grounded in crownz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crownzUnitCostWei : Nat := 1
def crownzMaxCap : Nat := 10000
def crownzDecimals : Nat := 9
inductive CrownzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
