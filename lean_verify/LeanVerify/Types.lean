-- Grounded in sortie (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sortieUnitCostWei : Nat := 1
def sortieMaxCap : Nat := 10000
def sortieDecimals : Nat := 9
inductive SortieErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
