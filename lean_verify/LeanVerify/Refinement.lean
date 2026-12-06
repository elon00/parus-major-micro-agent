import LeanVerify.Correctness
namespace LeanVerify
def parus_major_micro_agentInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parus_major_micro_agentMint parus_major_micro_agentInit 2 (2 * parus_major_micro_agentUnitCostWei)).isSome = true := by decide
example : parus_major_micro_agentMint { parus_major_micro_agentInit with locked := 2 } 1 parus_major_micro_agentUnitCostWei = none := by decide
example : parus_major_micro_agentAcceptOwner parus_major_micro_agentInit 0 = none := by decide
end LeanVerify
