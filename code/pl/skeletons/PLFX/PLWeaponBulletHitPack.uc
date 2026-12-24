// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u
// Performing command: 'obj decompile PLFX.PLWeaponBulletHitPack'
class PLWeaponBulletHitPack extends Actor
	notplaceable
	hidecategories(Shadow);

function ();

defaultproperties
{
	SmokeParticleCount=(Min=2.0000000,Max=2.0000000)
	SparkParticleCount=(Min=3.0000000,Max=3.0000000)
	DirtParticleCount=(Min=2.0000000,Max=2.0000000)
	WallHit[0]=Sound'WeaponSounds.bullet_hitwall1'
	WallHit[1]=Sound'WeaponSounds.bullet_hitwall2'
	RicHit[0]=Sound'WeaponSounds.bullet_ricochet1'
	RicHit[1]=Sound'WeaponSounds.bullet_ricochet2'
	SparkChance=0.3000000
	DirtChance=0.3000000
	WallHitSoundChance=1.0000000
	RicochetSoundChance=1.0000000
	bHidden=true
}
