Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchUlcer.BlowThisUp'
function BlowThisUp()
{
	local int Damage;

	__NFUN_262__(false, false, false);
	bHidden = true;
	Health = default.Health;
	p2e = __NFUN_278__(BreakEffectClass,,, Location);
	// End:0x51
	if(bFitEffectToProp)
	{
		FitTheEffect(p2e, Damage, HitLocation, Momentum);
	}
	__NFUN_264__(BreakingSound, 0, __NFUN_172__(float(SoundVolume), 255.0000000), false, SoundRadius, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.8000000)));
	// End:0x9F
	if(__NFUN_255__(Event, 'None'))
	{
		TriggerEvent(Event, self, Instigator);
	}
	return;
}
