import LeanVerify.Invariants
namespace LeanVerify
theorem substantia_nigra_dopamine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : substantia_nigra_dopamineMint st amt val = none := by
  simp [substantia_nigra_dopamineMint, hLock]

theorem substantia_nigra_dopamine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * substantia_nigra_dopamineUnitCostWei) : substantia_nigra_dopamineMint st amt val = none := by
  unfold substantia_nigra_dopamineMint
  simp [Nat.not_le_of_lt hUnder]

theorem substantia_nigra_dopamine_zero_owner_rejected (st : ContractState) :
    substantia_nigra_dopamineAcceptOwner st 0 = none := by
  simp [substantia_nigra_dopamineAcceptOwner]
end LeanVerify
