Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLPointsKActorExplodable.BlowThisUp'
function BlowThisUp()
{
	local @NULL HitLocation;

	// End:0x0B
	if(bBlownUp)
	{
		return;
	}
	// End:0x2E
	if(__NFUN_119__(CounterTrigger, none))
	{
		__NFUN_161__(CounterTrigger.UseTimes, __NFUN_147__(Points, 1));
	}
	TriggerEvent(DestroyedEvent, self, Instigator);
	super.BlowThisUp(HitLocation, Momentum);
	// End:0xA0
	if(__NFUN_119__(ExtraExplosionEffect, none))
	{
		Asplosion = __NFUN_278__(ExtraExplosionEffect,,, Location, Rotation);
		// End:0xA0
		if(__NFUN_119__(Asplosion, none))
		{
			Asplosion.Instigator = Instigator;
			Asplosion.__NFUN_298__(self);
		}
	}
	i = 0;
	J0xA7:

	// End:0xE9 [Loop If]
	if(__NFUN_150__(i, DamageSkins.Length))
	{
		// End:0xDF
		if(__NFUN_119__(DamageSkins[i], none))
		{
			Skins[i] = DamageSkins[i];
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA7;
	}
	return;
}
