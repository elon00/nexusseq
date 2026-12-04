import LeanVerify.Invariants
namespace LeanVerify
theorem nexusseq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusseqMint st amt val = none := by
  simp [nexusseqMint, hLock]

theorem nexusseq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusseqUnitCostWei) : nexusseqMint st amt val = none := by
  unfold nexusseqMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexusseq_zero_owner_rejected (st : ContractState) :
    nexusseqAcceptOwner st 0 = none := by
  simp [nexusseqAcceptOwner]
end LeanVerify
