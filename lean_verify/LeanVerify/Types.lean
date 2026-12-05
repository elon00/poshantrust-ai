-- Grounded in poshantrust-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def poshantrust_aiQuotaCap : Nat := 10000
def poshantrust_aiEpochUnit : Nat := 100000
inductive PoshantrustAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
