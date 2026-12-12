Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TeamInfo.GetHumanReadableName'
simulated function GetHumanReadableName()
{
	local string ReturnValue;

	// End:0x36
	if(__NFUN_122__(TeamName, default.TeamName))
	{
		// End:0x27
		if(__NFUN_150__(TeamIndex, 4))
		{
			return ColorNames[TeamIndex];
		}
		return __NFUN_168__(TeamName, string(TeamIndex));
	}
	return TeamName;
	return;
}
