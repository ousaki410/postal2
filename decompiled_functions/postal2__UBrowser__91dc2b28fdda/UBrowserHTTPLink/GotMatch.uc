Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserHTTPLink.GotMatch'
function GotMatch()
{
	local int MatchData;

	switch(MatchData)
	{
		// End:0xB3
		case 1:
			__NFUN_117__('Tick');
			// End:0x3E
			if(__NFUN_132__(__NFUN_122__(__NFUN_236__(PeekChar()), CR), __NFUN_122__(__NFUN_236__(PeekChar()), LF)))
			{
				ReadChar();
			}
			J0x3E:

			// End:0x7E [Loop If]
			if(__NFUN_132__(__NFUN_122__(__NFUN_234__(WaitResult, 1), CR), __NFUN_122__(__NFUN_234__(WaitResult, 1), LF)))
			{
				WaitResult = __NFUN_128__(WaitResult, __NFUN_147__(__NFUN_125__(WaitResult), 1));
				// [Loop Continue]
				goto J0x3E;
			}
			// End:0x9E
			if(__NFUN_123__(WaitResult, ""))
			{
				WaitFor(CR, 10.0000000, 1);				
			}
			else
			{
				WaitFor(CR, 10.0000000, 2);
			}
			// End:0x151
			break;
		// End:0x14B
		case 2:
			__NFUN_117__('Tick');
			// End:0xEB
			if(__NFUN_132__(__NFUN_122__(__NFUN_236__(PeekChar()), CR), __NFUN_122__(__NFUN_236__(PeekChar()), LF)))
			{
				ReadChar();
			}
			J0xEB:

			// End:0x12B [Loop If]
			if(__NFUN_132__(__NFUN_122__(__NFUN_234__(WaitResult, 1), CR), __NFUN_122__(__NFUN_234__(WaitResult, 1), LF)))
			{
				WaitResult = __NFUN_128__(WaitResult, __NFUN_147__(__NFUN_125__(WaitResult), 1));
				// [Loop Continue]
				goto J0xEB;
			}
			HandleServer(WaitResult);
			WaitFor(CR, 10.0000000, 2);
			// End:0x151
			break;
		// End:0xFFFF
		default:
			// End:0x151
			break;
			break;
	}
	return;
}
