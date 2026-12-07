import LeanVerify.Transitions
namespace LeanVerify
def yemen_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= yemen_sovereign_aiQuotaCap
end LeanVerify
