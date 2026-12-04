-- Grounded in electx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def electxUnitCostWei : Nat := 1
def electxMaxCap : Nat := 10000
def electxDecimals : Nat := 9
inductive ElectxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
