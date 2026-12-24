// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u
// Performing command: 'obj decompile PLFX.MountedWeaponBulletHitPack'
class MountedWeaponBulletHitPack extends PLWeaponBulletHitPack
	notplaceable
	hidecategories(Shadow);

defaultproperties
{
	DecalClass=Class'FX.MachineGunBulletSplat'
	SmokeEmitterClass=Class'PLFX.MountedWeaponHitSmoke'
	SparkEmitterClass=Class'PLFX.MountedWeaponHitSpark'
	DirtEmitterClass=Class'PLFX.MountedWeaponHitDirtClods'
	SparkChance=1.0000000
	DirtChance=1.0000000
	WallHitSoundChance=0.0000000
	RicochetSoundChance=0.0000000
}
