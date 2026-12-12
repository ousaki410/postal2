Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PropBreakable.BlowThisUp'
function BlowThisUp()
{
	local int Damage;

	__NFUN_113__('Broken');
	Health = 0.0000000;
	p2e = __NFUN_278__(BreakEffectClass,,, Location);
	// End:0x4A
	if(bFitEffectToProp)
	{
		FitTheEffect(p2e, Damage, HitLocation, Momentum);
	}
	__NFUN_264__(BreakingSound, 0, __NFUN_172__(float(SoundVolume), 255.0000000), false, SoundRadius, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.8000000)));
	// End:0x98
	if(__NFUN_255__(Event, 'None'))
	{
		TriggerEvent(Event, self, Instigator);
	}
	return;
}
