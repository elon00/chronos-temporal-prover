import LeanVerify.Correctness
namespace LeanVerify
def chronos_temporal_proverInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chronos_temporal_proverMint chronos_temporal_proverInit 2 (2 * chronos_temporal_proverUnitCostWei)).isSome = true := by decide
example : chronos_temporal_proverMint { chronos_temporal_proverInit with locked := 2 } 1 chronos_temporal_proverUnitCostWei = none := by decide
example : chronos_temporal_proverAcceptOwner chronos_temporal_proverInit 0 = none := by decide
end LeanVerify
