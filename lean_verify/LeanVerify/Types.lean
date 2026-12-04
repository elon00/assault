-- Grounded in assault (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assaultUnitCostWei : Nat := 1
def assaultMaxCap : Nat := 10000
def assaultDecimals : Nat := 9
inductive AssaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
