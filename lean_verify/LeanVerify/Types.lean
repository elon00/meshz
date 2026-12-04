-- Grounded in meshz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meshzUnitCostWei : Nat := 1
def meshzMaxCap : Nat := 10000
def meshzDecimals : Nat := 9
inductive MeshzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
