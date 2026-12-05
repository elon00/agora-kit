import LeanVerify.Invariants
namespace LeanVerify
theorem agora_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : agora_kitMint st amt val = none := by
  simp [agora_kitMint, hLock]

theorem agora_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * agora_kitUnitCostWei) : agora_kitMint st amt val = none := by
  unfold agora_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem agora_kit_zero_owner_rejected (st : ContractState) :
    agora_kitAcceptOwner st 0 = none := by
  simp [agora_kitAcceptOwner]
end LeanVerify
