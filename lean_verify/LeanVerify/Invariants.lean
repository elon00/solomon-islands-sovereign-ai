import LeanVerify.Transitions
namespace LeanVerify
def solomon_islands_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= solomon_islands_sovereign_aiQuotaCap
end LeanVerify
