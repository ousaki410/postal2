Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.WaitAtThisPosition'
function WaitAtThisPosition()
{
	local @NULL P;

	// End:0x1A
	if(__NFUN_114__(P.Controller, SquadLeader))
	{
		return false;
	}
	// End:0x60
	if(__NFUN_132__(__NFUN_132__(NeedWeapon(Bot(P.Controller)), __NFUN_114__(PlayerController(SquadLeader), none)), __NFUN_114__(SquadLeader.Pawn, none)))
	{
		return false;
	}
	return CloseToLeader(P);
	return;
}
