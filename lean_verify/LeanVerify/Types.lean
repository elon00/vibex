-- Grounded in vibex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vibexUnitCostWei : Nat := 1
def vibexMaxCap : Nat := 10000
def vibexDecimals : Nat := 9
inductive VibexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
