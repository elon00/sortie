import LeanVerify.Correctness
namespace LeanVerify
def sortieInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sortieMint sortieInit 2 (2 * sortieUnitCostWei)).isSome = true := by decide
example : sortieMint { sortieInit with locked := 2 } 1 sortieUnitCostWei = none := by decide
example : sortieAcceptOwner sortieInit 0 = none := by decide
end LeanVerify
