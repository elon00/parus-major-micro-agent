import LeanVerify.Invariants
namespace LeanVerify
theorem parus_major_micro_agent_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parus_major_micro_agentMint st amt val = none := by
  simp [parus_major_micro_agentMint, hLock]

theorem parus_major_micro_agent_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parus_major_micro_agentUnitCostWei) : parus_major_micro_agentMint st amt val = none := by
  unfold parus_major_micro_agentMint
  simp [Nat.not_le_of_lt hUnder]

theorem parus_major_micro_agent_zero_owner_rejected (st : ContractState) :
    parus_major_micro_agentAcceptOwner st 0 = none := by
  simp [parus_major_micro_agentAcceptOwner]
end LeanVerify
