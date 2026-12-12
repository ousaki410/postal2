Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.SetHolder'
function SetHolder()
{
	local @NULL C;

	// End:0x31
	if(__NFUN_119__(Bot(C), none))
	{
		S = CTFSquadAI(Bot(C).Squad);		
	}
	else
	{
		// End:0x7B
		if(__NFUN_119__(PlayerController(C), none))
		{
			S = CTFSquadAI(MpTeamInfo(C.PlayerReplicationInfo.Team).AI.FindHumanSquad());
		}
	}
	// End:0x9A
	if(__NFUN_119__(S, none))
	{
		S.EnemyFlagTakenBy(C);
	}
	super.SetHolder(C);
	C.SendMessage(none, 'Other', C.GetMessageIndex('GOTENEMYFLAG'), 10.0000000, 'Team');
	return;
}
