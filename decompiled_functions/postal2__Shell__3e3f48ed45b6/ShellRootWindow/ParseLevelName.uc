Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.ParseLevelName'
function ParseLevelName()
{
	local string URL;

	// End:0x35
	if(__NFUN_154__(__NFUN_126__(__NFUN_235__(URL), __NFUN_235__("Postal2://")), 0))
	{
		URL = __NFUN_234__(URL, __NFUN_147__(__NFUN_125__(URL), 10));
	}
	j = __NFUN_126__(URL, "/");
	// End:0x6E
	if(__NFUN_153__(j, 0))
	{
		URL = __NFUN_234__(URL, __NFUN_147__(__NFUN_147__(__NFUN_125__(URL), j), 1));
	}
	i = __NFUN_126__(URL, "#");
	j = __NFUN_126__(URL, "?");
	// End:0xB9
	if(__NFUN_153__(i, 0))
	{
		// End:0xB6
		if(__NFUN_153__(j, 0))
		{
			i = __NFUN_249__(i, j);
		}		
	}
	else
	{
		i = j;
	}
	// End:0xDC
	if(__NFUN_153__(i, 0))
	{
		return __NFUN_128__(URL, i);
	}
	return URL;
	return;
}
