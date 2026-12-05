import LeanVerify.Invariants
namespace LeanVerify
theorem sortie_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sortieMint st amt val = none := by
  simp [sortieMint, hLock]

theorem sortie_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sortieUnitCostWei) : sortieMint st amt val = none := by
  unfold sortieMint
  simp [Nat.not_le_of_lt hUnder]

theorem sortie_zero_owner_rejected (st : ContractState) :
    sortieAcceptOwner st 0 = none := by
  simp [sortieAcceptOwner]
end LeanVerify
