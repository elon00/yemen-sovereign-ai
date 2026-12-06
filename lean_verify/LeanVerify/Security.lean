import LeanVerify.Invariants
namespace LeanVerify
theorem yemen_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : yemen_sovereign_aiExecute st n c sig = none := by
  simp [yemen_sovereign_aiExecute, hP]

theorem yemen_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    yemen_sovereign_aiExecute st n c false = none := by
  simp [yemen_sovereign_aiExecute]

theorem yemen_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : yemen_sovereign_aiExecute st n c sig = none := by
  unfold yemen_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
