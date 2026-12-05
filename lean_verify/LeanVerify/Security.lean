import LeanVerify.Invariants
namespace LeanVerify
theorem poshantrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : poshantrust_aiExecute st n c sig = none := by
  simp [poshantrust_aiExecute, hP]

theorem poshantrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    poshantrust_aiExecute st n c false = none := by
  simp [poshantrust_aiExecute]

theorem poshantrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : poshantrust_aiExecute st n c sig = none := by
  unfold poshantrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
