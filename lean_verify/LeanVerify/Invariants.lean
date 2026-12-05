import LeanVerify.Transitions
namespace LeanVerify
def deviceslash_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deviceslash_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
