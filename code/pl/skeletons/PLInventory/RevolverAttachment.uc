// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u
// Performing command: 'obj decompile PLInventory.RevolverAttachment'
class RevolverAttachment extends P2WeaponAttachment
	hidecategories(Shadow);

defaultproperties
{
	MuzzleFlashClass=Class'Inventory.PistolMuzzleFlash'
	MuzzleOffset=(X=28.0000000,Y=0.0000000,Z=5.0000000)
	WeapClass=Class'PLInventory.RevolverWeapon'
	FireSound=Sound'PLWeapons.Revolver.Revolver_shoot1'
	CatOffset=(X=28.0000000,Y=0.0000000,Z=7.0000000)
	DrawType=8
	RelativeLocation=(X=0.0000000,Y=1.0000000,Z=-0.3000000)
	RelativeRotation=(Pitch=0,Yaw=0,Roll=32768)
	StaticMesh=StaticMesh'PL_Weapons_Mesh.Revolver.TP_Magnum'
}
