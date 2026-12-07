import LeanVerify.Invariants
namespace LeanVerify
theorem solomon_islands_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : solomon_islands_sovereign_aiExecute st n c sig = none := by
  simp [solomon_islands_sovereign_aiExecute, hP]

theorem solomon_islands_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    solomon_islands_sovereign_aiExecute st n c false = none := by
  simp [solomon_islands_sovereign_aiExecute]

theorem solomon_islands_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : solomon_islands_sovereign_aiExecute st n c sig = none := by
  unfold solomon_islands_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
