import LeanVerify.Correctness
namespace LeanVerify
def cassini_huygens_descentInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cassini_huygens_descentMint cassini_huygens_descentInit 2 (2 * cassini_huygens_descentUnitCostWei)).isSome = true := by decide
example : cassini_huygens_descentMint { cassini_huygens_descentInit with locked := 2 } 1 cassini_huygens_descentUnitCostWei = none := by decide
example : cassini_huygens_descentAcceptOwner cassini_huygens_descentInit 0 = none := by decide
end LeanVerify
