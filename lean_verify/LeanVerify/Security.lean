import LeanVerify.Invariants
namespace LeanVerify
theorem chronos_temporal_prover_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chronos_temporal_proverMint st amt val = none := by
  simp [chronos_temporal_proverMint, hLock]

theorem chronos_temporal_prover_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chronos_temporal_proverUnitCostWei) : chronos_temporal_proverMint st amt val = none := by
  unfold chronos_temporal_proverMint
  simp [Nat.not_le_of_lt hUnder]

theorem chronos_temporal_prover_zero_owner_rejected (st : ContractState) :
    chronos_temporal_proverAcceptOwner st 0 = none := by
  simp [chronos_temporal_proverAcceptOwner]
end LeanVerify
