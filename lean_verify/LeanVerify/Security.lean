import LeanVerify.Invariants
namespace LeanVerify
theorem fanx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fanx_gateMint st amt val = none := by
  simp [fanx_gateMint, hLock]

theorem fanx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fanx_gateUnitCostWei) : fanx_gateMint st amt val = none := by
  unfold fanx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem fanx_gate_zero_owner_rejected (st : ContractState) :
    fanx_gateAcceptOwner st 0 = none := by
  simp [fanx_gateAcceptOwner]
end LeanVerify
