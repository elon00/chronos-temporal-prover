-- Grounded in chronos-temporal-prover (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chronos_temporal_proverUnitCostWei : Nat := 100000
def chronos_temporal_proverMaxCap : Nat := 10000
def chronos_temporal_proverDecimals : Nat := 18
inductive ChronosTemporalProverErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
