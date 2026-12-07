-- Grounded in parus-major-micro-agent (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def parus_major_micro_agentUnitCostWei : Nat := 100000
def parus_major_micro_agentMaxCap : Nat := 10000
def parus_major_micro_agentDecimals : Nat := 18
inductive ParusMajorMicroAgentErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
