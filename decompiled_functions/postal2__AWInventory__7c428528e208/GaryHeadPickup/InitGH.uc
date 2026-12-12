Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadPickup.InitGH'
function InitGH()
{
	local @NULL useinfo;

	useinfo = P2GameInfoSingle(Level.Game);
	// End:0x69
	if(__NFUN_119__(useinfo, none))
	{
		// End:0x3A
		if(__NFUN_114__(useinfo.TheGameState, none))
		{
			return;
		}
		// End:0x69
		if(__NFUN_132__(__NFUN_129__(useinfo.VerifyGH()), __NFUN_129__(useinfo.VerifySeqTime())))
		{
			__NFUN_279__();
			return;
		}
	}
	// End:0x96
	if(__NFUN_119__(FireClass, none))
	{
		MyFire = __NFUN_278__(FireClass, self,, Location);
		MyFire.__NFUN_298__(self);
	}
	__NFUN_118__('Tick');
	return;
}
