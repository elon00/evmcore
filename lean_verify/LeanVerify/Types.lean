-- Grounded in evmcore (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evmcoreUnitCostWei : Nat := 100000
def evmcoreMaxCap : Nat := 10000
def evmcoreDecimals : Nat := 18
inductive EvmcoreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
