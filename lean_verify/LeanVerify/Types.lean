-- Grounded in nexusseq (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusseqUnitCostWei : Nat := 100000
def nexusseqMaxCap : Nat := 10000
def nexusseqDecimals : Nat := 18
inductive NexusseqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
