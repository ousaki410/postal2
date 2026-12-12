Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserHTTPClient.Tick'
event Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	DoBufferQueueIO();
	J0x11:

	NextState = CurrentState;
	switch(CurrentState)
	{
		// End:0x9E
		case 1:
			bGotData = ReadBufferedLine(Line);
			// End:0x9B
			if(bGotData)
			{
				i = __NFUN_126__(Line, " ");
				Result = int(__NFUN_127__(Line, __NFUN_146__(i, 1)));
				// End:0x93
				if(__NFUN_130__(__NFUN_155__(Result, 200), __NFUN_155__(Result, 302)))
				{
					SetError(Result);
					return;
				}
				NextState = 2;
			}
			// End:0x16B
			break;
		// End:0x14D
		case 2:
			bGotData = ReadBufferedLine(Line);
			// End:0x14A
			if(bGotData)
			{
				// End:0x136
				if(__NFUN_155__(__NFUN_126__(Line, "Location:"), -1))
				{
					Line = __NFUN_234__(Line, __NFUN_147__(__NFUN_125__(Line), 10));
					Line = __NFUN_234__(Line, __NFUN_147__(__NFUN_125__(Line), 7));
					ServerAddress = __NFUN_128__(Line, __NFUN_126__(Line, "/"));
					NextState = 1;
					ResetBuffer();
					DoBind();
					return;
				}
				// End:0x14A
				if(__NFUN_122__(Line, ""))
				{
					NextState = 3;
				}
			}
			// End:0x16B
			break;
		// End:0x15D
		case 3:
			bGotData = false;
			// End:0x16B
			break;
		// End:0xFFFF
		default:
			bGotData = false;
			// End:0x16B
			break;
			break;
	}
	CurrentState = NextState;
	// End:0x11
	if(!(__NFUN_129__(bGotData)))
		goto J0x11;
	// End:0x1BF
	if(bClosed)
	{
		__NFUN_118__('Tick');
		// End:0x1A8
		if(__NFUN_154__(CurrentState, 3))
		{
			HTTPReceivedData(InputBuffer);
		}
		// End:0x1BF
		if(__NFUN_154__(CurrentState, 4))
		{
			HTTPError(ErrorCode);
		}
	}
	return;
}
