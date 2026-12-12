Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.FlamethrowerEmitter.DieOut.BeginState'
event BeginState()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x3B [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].ParticlesPerSecond = 0.0000000;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	AutoDestroy = true;
	FireRingInterval = 0.0000000;
	DamageRate = 0.0000000;
	return;
}
