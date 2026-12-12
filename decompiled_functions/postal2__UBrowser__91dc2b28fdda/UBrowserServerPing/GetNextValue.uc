Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.GetNextValue'
function GetNextValue()
{
	local string In;

	Result = "";
	bFoundStart = false;
	i = 0;
	J0x17:

	// End:0xAA [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(In)))
	{
		// End:0x83
		if(bFoundStart)
		{
			// End:0x66
			if(__NFUN_122__(__NFUN_127__(In, i, 1), "\\"))
			{
				Out = __NFUN_234__(In, __NFUN_147__(__NFUN_125__(In), i));
				return true;				
			}
			else
			{
				Result = __NFUN_112__(Result, __NFUN_127__(In, i, 1));
			}
			// [Explicit Continue]
			goto J0xA0;
		}
		// End:0xA0
		if(__NFUN_122__(__NFUN_127__(In, i, 1), "\\"))
		{
			bFoundStart = true;
		}
		J0xA0:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x17;
	}
	return false;
	return;
}
