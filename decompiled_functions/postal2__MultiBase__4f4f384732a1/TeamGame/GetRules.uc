Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.GetRules'
function GetRules()
{
	local string ReturnValue;

	ResultSet = super.GetRules();
	// End:0x3C
	if(bAutoFillBots)
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\balanceteams\\"), string(bBalanceTeams));
	}
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\playersbalanceteams\\"), string(bPlayersBalanceTeams));
	ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\friendlyfire\\"), string(int(__NFUN_171__(FriendlyFireScale, float(100))))), "%");
	return ResultSet;
	return;
}
