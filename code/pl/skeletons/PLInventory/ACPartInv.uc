// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.ACPartInv'
class ACPartInv extends OwnedInv
	hidecategories(Shadow);

function ();

defaultproperties
{
	bCanThrow=false
	UseForErrands=1
	PowerupName="Air Conditioning Parts"
	PowerupDesc="You need to collect three of these for Mike J."
	InventoryGroup=102
	GroupOffset=17
	PickupClass=Class'PLInventory.ACPartPickup'
	Icon=Texture'PLHud.Icons.Icon_Inv_ACParts'
}
