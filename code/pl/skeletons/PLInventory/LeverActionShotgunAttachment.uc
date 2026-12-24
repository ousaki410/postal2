// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.LeverActionShotgunAttachment'
class LeverActionShotgunAttachment extends P2DualWeaponAttachment
	hidecategories(Shadow);

defaultproperties
{
	MuzzleFlashClass=Class'Inventory.ShotgunMuzzleFlash'
	MuzzleOffset=(X=75.0000000,Y=0.0000000,Z=5.0000000)
	WeapClass=Class'PLInventory.LeverActionShotgunWeapon'
	FireSound=Sound'WeaponSounds.shotgun_fire'
	CatOffset=(X=75.0000000,Y=-3.0000000,Z=7.5000000)
	DrawType=8
	RelativeLocation=(X=0.0000000,Y=1.0000000,Z=-0.3000000)
	RelativeRotation=(Pitch=0,Yaw=0,Roll=32768)
	StaticMesh=StaticMesh'PL_Weapons_Mesh.1887.TP_1887'
}
