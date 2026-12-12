Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:334 Names Offset:64 Exports Count:152 Exports Offset:37720 Imports Count:156 Imports Offset:36360
GUID:39CABE214CE1128AD476C1A79E705F44
Generations Count:1
Performing command: 'obj decompile FX2.MuzzleFlash_Minigun.DynamicLight.Tick'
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
