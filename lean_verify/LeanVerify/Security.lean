import LeanVerify.Invariants
namespace LeanVerify
theorem irisx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : irisxMint st amt val = none := by
  simp [irisxMint, hLock]

theorem irisx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * irisxUnitCostWei) : irisxMint st amt val = none := by
  unfold irisxMint
  simp [Nat.not_le_of_lt hUnder]

theorem irisx_zero_owner_rejected (st : ContractState) :
    irisxAcceptOwner st 0 = none := by
  simp [irisxAcceptOwner]
end LeanVerify
