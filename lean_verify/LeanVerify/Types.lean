-- Grounded in irisx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def irisxUnitCostWei : Nat := 1
def irisxMaxCap : Nat := 10000
def irisxDecimals : Nat := 9
inductive IrisxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
