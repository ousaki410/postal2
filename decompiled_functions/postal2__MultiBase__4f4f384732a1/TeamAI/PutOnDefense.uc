Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.PutOnDefense'
function PutOnDefense()
{
	local @NULL B;

	o = GetLeastDefendedObjective();
	// End:0x6C
	if(__NFUN_119__(o, none))
	{
		// End:0x4D
		if(__NFUN_114__(o.DefenseSquad, none))
		{
			o.DefenseSquad = AddSquadWithLeader(B, o);			
		}
		else
		{
			o.DefenseSquad.AddBot(B);
		}
		return true;
	}
	return false;
	return;
}
