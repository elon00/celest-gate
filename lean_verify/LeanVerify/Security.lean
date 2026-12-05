import LeanVerify.Invariants
namespace LeanVerify
theorem celest_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : celest_gateMint st amt val = none := by
  simp [celest_gateMint, hLock]

theorem celest_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * celest_gateUnitCostWei) : celest_gateMint st amt val = none := by
  unfold celest_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem celest_gate_zero_owner_rejected (st : ContractState) :
    celest_gateAcceptOwner st 0 = none := by
  simp [celest_gateAcceptOwner]
end LeanVerify
