Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xMuzzleFlashEmitter.DynamicLight.Tick'
simulated event Tick()
{
	local float Delta;

	// End:0x31
	if(__NFUN_151__(TickCount, MaxTickCount))
	{
		// End:0x2A
		if(__NFUN_177__(LightBrightness, float(0)))
		{
			__NFUN_185__(LightBrightness, float(50));			
		}
		else
		{
			__NFUN_113__('None');
		}
	}
	__NFUN_165__(TickCount);
	return;
}
