// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.PhotoPickup'
class PhotoPickup extends P2WeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

defaultproperties
{
	InventoryType=Class'PLInventory.PhotoWeapon'
	PickupMessage="You picked up a photo of Champ."
	DrawType=8
	StaticMesh=StaticMesh'PL_Weapons_Mesh.Photo.PhotoPickup'
}
