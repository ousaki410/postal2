// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.LeverActionShotgunPickup'
class LeverActionShotgunPickup extends P2DualWieldWeaponPickup
	hidecategories(Shadow,Force,Karma,LightColor,Lighting,Shadow);

defaultproperties
{
	AmmoGiveCount=5
	DeadNPCAmmoGiveRange=(Min=1.0000000,Max=5.0000000)
	BounceSound=Sound'MiscSounds.PickupSounds.gun_bounce'
	MPAmmoGiveCount=5
	ShortSleeveType=Class'PLInventory.LeverActionShotgunWeapon'
	InventoryType=Class'PLInventory.LeverActionShotgunWeapon'
	PickupMessage="You picked up a Lever Action Shotgun."
	DrawType=8
	StaticMesh=StaticMesh'PL_Weapons_Mesh.1887.PU_1887'
}
