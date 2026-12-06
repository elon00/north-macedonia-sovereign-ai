import LeanVerify.Invariants
namespace LeanVerify
theorem north_macedonia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : north_macedonia_sovereign_aiExecute st n c sig = none := by
  simp [north_macedonia_sovereign_aiExecute, hP]

theorem north_macedonia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    north_macedonia_sovereign_aiExecute st n c false = none := by
  simp [north_macedonia_sovereign_aiExecute]

theorem north_macedonia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : north_macedonia_sovereign_aiExecute st n c sig = none := by
  unfold north_macedonia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
