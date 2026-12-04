import LeanVerify.Invariants
namespace LeanVerify
theorem streamz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : streamzMint st amt val = none := by
  simp [streamzMint, hLock]

theorem streamz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * streamzUnitCostWei) : streamzMint st amt val = none := by
  unfold streamzMint
  simp [Nat.not_le_of_lt hUnder]

theorem streamz_zero_owner_rejected (st : ContractState) :
    streamzAcceptOwner st 0 = none := by
  simp [streamzAcceptOwner]
end LeanVerify
