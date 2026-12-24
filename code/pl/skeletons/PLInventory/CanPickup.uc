// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.CanPickup'
class CanPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

var bool bMoneyGoesToCharity;

defaultproperties
{
	bMoneyGoesToCharity=true
	InventoryType=Class'PLInventory.CanWeapon'
	PickupMessage="You picked up a Collection Can."
	DrawType=8
	StaticMesh=StaticMesh'MrD_PL_Mesh.Misc.OldTinCup_D'
}
