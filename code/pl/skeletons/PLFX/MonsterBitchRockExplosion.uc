// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u
// Performing command: 'obj decompile PLFX.MonsterBitchRockExplosion'
class MonsterBitchRockExplosion extends P2Explosion
	hidecategories(Shadow);

state Exploding
{
}

defaultproperties
{
	puddclass=Class'FX.FirePuddle'
	pillclass=Class'FX.FirePillar'
	ballclass=Class'FX.FireBall'
	ExplodingSound=Sound'WeaponSounds.grenade_explodeground'
	ExplosionMag=80000.0000000
	ExplosionDamage=130.0000000
	ExplosionRadius=800.0000000
	MyDamageType=Class'BaseFX.FireExplodedDamage'
	Emitters=/* Array type was not detected. */
	LifeSpan=10.0000000
	TransientSoundRadius=1200.0000000
}
