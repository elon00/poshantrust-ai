import LeanVerify.Transitions
namespace LeanVerify
def poshantrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= poshantrust_aiQuotaCap
end LeanVerify
