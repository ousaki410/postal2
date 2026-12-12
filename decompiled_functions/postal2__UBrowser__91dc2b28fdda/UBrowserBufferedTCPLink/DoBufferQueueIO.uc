Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserBufferedTCPLink.DoBufferQueueIO'
function DoBufferQueueIO()
{
	local int i;

	J0x00:
	// End:0x132 [Loop If]
	if(bWaiting)
	{
		// End:0x34
		if(__NFUN_177__(Level.TimeSeconds, WaitTimeoutTime))
		{
			bWaiting = false;
			GotMatchTimeout(WaitMatchData);
		}
		// End:0x8D
		if(__NFUN_151__(WaitForCountChars, 0))
		{
			// End:0x53
			if(__NFUN_150__(__NFUN_125__(InputBuffer), WaitForCountChars))
			{
				// [Explicit Break]
				goto J0x132;
			}
			WaitResult = __NFUN_128__(InputBuffer, WaitForCountChars);
			InputBuffer = __NFUN_127__(InputBuffer, WaitForCountChars);
			bWaiting = false;
			GotMatch(WaitMatchData);			
		}
		else
		{
			i = __NFUN_126__(InputBuffer, WaitingFor);
			// End:0xD1
			if(__NFUN_130__(__NFUN_154__(i, -1), __NFUN_122__(WaitingFor, CR)))
			{
				i = __NFUN_126__(InputBuffer, LF);
			}
			// End:0x12C
			if(__NFUN_155__(i, -1))
			{
				WaitResult = __NFUN_128__(InputBuffer, __NFUN_146__(i, __NFUN_125__(WaitingFor)));
				InputBuffer = __NFUN_127__(InputBuffer, __NFUN_146__(i, __NFUN_125__(WaitingFor)));
				bWaiting = false;
				GotMatch(WaitMatchData);				
			}
			else
			{
				// [Explicit Break]
				goto J0x132;
			}
		}
		// [Loop Continue]
		goto J0x00;
	}
	J0x132:

	// End:0x15E
	if(IsConnected())
	{
		i = SendText(OutputBuffer);
		OutputBuffer = __NFUN_127__(OutputBuffer, i);
	}
	return;
}
