Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xMuzzleFlashEmitter.SetEmitterLifetime'
simulated function SetEmitterLifetime()
{
	local float NewMin;

	// End:0x28
	if(__NFUN_181__(NewMin, float(0)))
	{
		Emitters[0].LifetimeRange.Min = NewMin;
	}
	// End:0x6A
	if(__NFUN_181__(NewMax, float(0)))
	{
		Emitters[0].LifetimeRange.Max = NewMax;
		// End:0x6A
		if(__NFUN_177__(NewMax, default.LifeSpan))
		{
			LifeSpan = NewMax;
		}
	}
	return;
}
