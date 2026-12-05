-- Grounded in zenithx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zenithxUnitCostWei : Nat := 1
def zenithxMaxCap : Nat := 10000
def zenithxDecimals : Nat := 9
inductive ZenithxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
