Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.BloodBodyFeeder.CapChildPuddleRadii'
function CapChildPuddleRadii()
{
	local float FirstRadMax;

	FirstRadMax = FPuddle.UseColRadius;
	checkfluid = FPuddle.Next;
	J0x28:

	// End:0xC2 [Loop If]
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(checkfluid.bDeleteMe), __NFUN_119__(checkfluid, none)), __NFUN_150__(ct, 5000)))
	{
		// End:0xA4
		if(checkfluid.__NFUN_303__('FluidPuddle'))
		{
			// End:0xA4
			if(__NFUN_177__(FluidPuddle(checkfluid).RadMax, FirstRadMax))
			{
				FluidPuddle(checkfluid).RadMax = FirstRadMax;
			}
		}
		checkfluid = checkfluid.Next;
		__NFUN_165__(ct);
		// [Loop Continue]
		goto J0x28;
	}
	return;
}
