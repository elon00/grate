-- Grounded in grate (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grateUnitCostWei : Nat := 1
def grateMaxCap : Nat := 10000
def grateDecimals : Nat := 9
inductive GrateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
