Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserFavoritesFact.ParseOption'
function ParseOption()
{
	local string Input;

	J0x00:
	// End:0x87 [Loop If]
	if(true)
	{
		// End:0x46
		if(__NFUN_154__(pos, 0))
		{
			i = __NFUN_126__(Input, "\\");
			// End:0x40
			if(__NFUN_155__(i, -1))
			{
				Input = __NFUN_128__(Input, i);
			}
			return Input;
		}
		i = __NFUN_126__(Input, "\\");
		// End:0x68
		if(__NFUN_154__(i, -1))
		{
			return "";
		}
		Input = __NFUN_127__(Input, __NFUN_146__(i, 1));
		__NFUN_166__(pos);
		// [Loop Continue]
		goto J0x00;
	}
	return;
}
