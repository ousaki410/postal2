Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.RatePlayerStart'
function RatePlayerStart()
{
	local @NULL N;

	P = PlayerStart(N);
	// End:0x67
	if(__NFUN_119__(P, none))
	{
		// End:0x31
		if(__NFUN_119__(MapPreviewPoint(P), none))
		{
			return 9999.0000000;
		}
		// End:0x61
		if(P.bSinglePlayerStart)
		{
			// End:0x5B
			if(P.bEnabled)
			{
				return 1000.0000000;
			}
			return 20.0000000;
		}
		return 10.0000000;
	}
	return 0.0000000;
	return;
}
