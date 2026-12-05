-- Grounded in bryan-parno-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bryan_parno_aiUnitCostWei : Nat := 1
def bryan_parno_aiMaxCap : Nat := 10000
def bryan_parno_aiDecimals : Nat := 9
inductive BryanParnoAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
