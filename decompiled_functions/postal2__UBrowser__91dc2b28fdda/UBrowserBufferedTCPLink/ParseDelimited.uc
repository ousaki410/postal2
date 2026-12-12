Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserBufferedTCPLink.ParseDelimited'
function ParseDelimited()
{
	local string Text;

	Result = "";
	Found = 1;
	i = 0;
	J0x16:

	// End:0xBA [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(Text)))
	{
		S = __NFUN_127__(Text, i, 1);
		// End:0x8F
		if(__NFUN_155__(__NFUN_126__(Delimiter, S), -1))
		{
			// End:0x85
			if(__NFUN_154__(Found, Count))
			{
				// End:0x7F
				if(bToEndOfLine)
				{
					return __NFUN_112__(Result, __NFUN_127__(Text, i));					
				}
				else
				{
					return Result;
				}
			}
			__NFUN_165__(Found);
			// [Explicit Continue]
			goto J0xB0;
		}
		// End:0xB0
		if(__NFUN_153__(Found, Count))
		{
			Result = __NFUN_112__(Result, S);
		}
		J0xB0:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x16;
	}
	return Result;
	return;
}
