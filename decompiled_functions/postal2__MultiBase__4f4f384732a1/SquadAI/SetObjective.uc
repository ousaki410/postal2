Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.SetObjective'
function SetObjective()
{
	local @NULL o;

	SquadObjective = o;
	// End:0x1F
	if(__NFUN_119__(SquadObjective, none))
	{
		SetAlternatePath();		
	}
	else
	{
		__NFUN_231__(__NFUN_112__("No objective for squad with leader ", string(SquadLeader)));
	}
	return;
}
