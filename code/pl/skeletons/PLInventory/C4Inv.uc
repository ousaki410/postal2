// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.C4Inv'
class C4Inv extends OwnedInv
	hidecategories(Shadow);

defaultproperties
{
	bCanThrow=false
	UseForErrands=1
	bAllowHints=false
	PowerupName="C4 Explosives"
	PowerupDesc="Needed to blast open the seal at the Hell Hole."
	InventoryGroup=102
	GroupOffset=22
	PickupClass=Class'PLInventory.C4Pickup'
	Icon=Texture'PLHud.Icons.Icon_Inv_C4'
}
