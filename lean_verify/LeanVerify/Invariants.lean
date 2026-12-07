import LeanVerify.Transitions
namespace LeanVerify
def north_macedonia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= north_macedonia_sovereign_aiQuotaCap
end LeanVerify
