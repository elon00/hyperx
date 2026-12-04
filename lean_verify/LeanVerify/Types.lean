-- Grounded in hyperx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperxUnitCostWei : Nat := 1
def hyperxMaxCap : Nat := 10000
def hyperxDecimals : Nat := 9
inductive HyperxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
