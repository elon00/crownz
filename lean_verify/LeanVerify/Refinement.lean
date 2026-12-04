import LeanVerify.Correctness
namespace LeanVerify
def crownzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crownzMint crownzInit 2 (2 * crownzUnitCostWei)).isSome = true := by decide
example : crownzMint { crownzInit with locked := 2 } 1 crownzUnitCostWei = none := by decide
example : crownzAcceptOwner crownzInit 0 = none := by decide
end LeanVerify
