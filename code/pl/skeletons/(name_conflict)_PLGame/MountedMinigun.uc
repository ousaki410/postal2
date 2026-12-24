// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u
// Performing command: 'obj decompile (name_conflict)_PLGame.MountedMinigun'
class MountedMinigun extends MountedWeapon
	placeable
	hidecategories(Shadow);

	function ();

defaultproperties
{
		MuzzleFlashBone="Bone_Flash"
		BarrelBone="Bone_Barrel"
		PivotBone="Bone_Pivot"
		BaseBone="Bone_Base"
		BarrelMaxSpinRate=500000
		BarrelAccelerationRate=1000000
		BarrelDecelerationRate=150000
		FireAmbientSound=Sound'TempMinigunSounds.minigun_shoot'
		WindDownSound=Sound'TempMinigunSounds.minigun_wind_down'
		MFClass=Class'FX2.MuzzleFlash_Minigun'
		MFRelativeLocation=(X=5.0000000,Y=0.0000000,Z=0.0000000)
		FiringModes=(FireType=1,DamageAmount=10.0000000,Momentum=30000.0000000,FireInterval=0.0200000,Accuracy=0.2500000,TraceDist=10000.0000000,NPCFireInterval=0.1000000,NPCDamageAmount=5.0000000,NPCAccuracy=0.5000000,FireOffset=(X=104.0000000,Y=0.0000000,Z=30.0000000),DamageType=Class'BaseFX.MinigunDamage')
		CameraFOV=70.0000000
		CameraOffset=(X=0.0000000,Y=0.4500000,Z=45.5999985)
		TriggerOffset=(X=-80.0000000,Y=0.0000000,Z=0.0000000)
		DismountOffset=(X=-80.0000000,Y=0.0000000,Z=-16.0000000)
		BulletHitPackClass=Class'PLFX.MountedWeaponBulletHitPack'
		Message="Press %KEY_InventoryActivate% for a good time!"
		HUDIcon=Texture'MrD_PL_Tex.HUD.MiniGun_HUD'
		DrawType=2
		Mesh=SkeletalMesh'MrD_PL_Anims.M_MiniGun_D'
		DrawScale=0.5500000
		SoundRadius=512.0000000
		SoundVolume=255
	}
