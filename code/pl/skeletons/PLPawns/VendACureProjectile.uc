// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript
// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)
// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u
// Performing command: 'obj decompile PLPawns.VendACureProjectile'
class VendACureProjectile extends BossMilkProjectile
	hidecategories(Shadow);

state Flying
{
}

defaultproperties
{
	TrailClass=Class'PLFX.UrineProjectileTrail'
	explclass=Class'PLFX.UrineExplosion'
	explflyclass=Class'PLFX.UrineExplosionAir'
	MaxSpeed=16384.0000000
	MyDamageType=Class'PLFX.UrineGlobDamage'
}
