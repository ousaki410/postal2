Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLPointsKActorExplodable.TakeDamage'
function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0x48
	if(__NFUN_132__(__NFUN_180__(Health, float(0)), __NFUN_130__(__NFUN_178__(PeeHealth, float(0)), bUsePeeHealth)))
	{
		return;
	}
	// End:0x106
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.UrineDamage'), bUsePeeHealth))
	{
		KWake();
		__NFUN_185__(PeeHealth, TickDeltaTime);
		// End:0x106
		if(__NFUN_178__(PeeHealth, float(0)))
		{
			TempF = __NFUN_172__(CollisionRadius, float(2));
			HitLocation.X = __NFUN_174__(Location.X, __NFUN_175__(__NFUN_171__(CollisionRadius, __NFUN_195__()), TempF));
			HitLocation.Y = __NFUN_174__(Location.Y, __NFUN_175__(__NFUN_171__(CollisionRadius, __NFUN_195__()), TempF));
			HitLocation.Z = Location.Z;
			BlowThisUp(HitLocation, Momentum);
		}
	}
	return;
}
