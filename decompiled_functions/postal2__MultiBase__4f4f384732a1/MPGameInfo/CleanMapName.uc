Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameInfo.CleanMapName'
static function CleanMapName()
{
	local string MapName;

	// End:0x2F
	if(__NFUN_124__(__NFUN_234__(MapName, 4), ".fuk"))
	{
		Clean = __NFUN_128__(MapName, __NFUN_147__(__NFUN_125__(MapName), 4));		
	}
	else
	{
		Clean = MapName;
	}
	Dash = __NFUN_126__(Clean, "-");
	// End:0x6A
	if(__NFUN_151__(Dash, 0))
	{
		Clean = __NFUN_127__(Clean, __NFUN_146__(Dash, 1));
	}
	return Clean;
	return;
}
