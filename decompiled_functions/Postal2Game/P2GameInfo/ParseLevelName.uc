Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.ParseLevelName'
function ParseLevelName()
{
	local string URL;

	i = __NFUN_126__(URL, "#");
	j = __NFUN_126__(URL, "?");
	// End:0x4B
	if(__NFUN_153__(i, 0))
	{
		// End:0x48
		if(__NFUN_153__(j, 0))
		{
			i = __NFUN_249__(i, j);
		}		
	}
	else
	{
		i = j;
	}
	// End:0x6E
	if(__NFUN_153__(i, 0))
	{
		return __NFUN_128__(URL, i);
	}
	return URL;
	return;
}
