Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameInfo.GetNumPlayers'
function GetNumPlayers()
{
	local int ReturnValue;

	// End:0x18
	if(__NFUN_151__(NumPlayers, 0))
	{
		return __NFUN_146__(NumPlayers, NumBots);
	}
	return __NFUN_249__(MinPlayers, __NFUN_145__(MaxPlayers, 2));
	return;
}
