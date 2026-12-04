-- Grounded in raidenx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raidenxUnitCostWei : Nat := 100000
def raidenxMaxCap : Nat := 10000
def raidenxDecimals : Nat := 18
inductive RaidenxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
