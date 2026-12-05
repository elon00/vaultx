import LeanVerify.Invariants
namespace LeanVerify
theorem vaultx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vaultxMint st amt val = none := by
  simp [vaultxMint, hLock]

theorem vaultx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vaultxUnitCostWei) : vaultxMint st amt val = none := by
  unfold vaultxMint
  simp [Nat.not_le_of_lt hUnder]

theorem vaultx_zero_owner_rejected (st : ContractState) :
    vaultxAcceptOwner st 0 = none := by
  simp [vaultxAcceptOwner]
end LeanVerify
