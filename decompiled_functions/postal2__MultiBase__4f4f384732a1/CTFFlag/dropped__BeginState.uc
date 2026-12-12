Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.dropped.BeginState'
function BeginState()
{
	__NFUN_118__('Touch');
	Level.Game.GameReplicationInfo.FlagState[int(TeamNum)] = 3;
	super.BeginState();
	bCollideWorld = true;
	__NFUN_283__(__NFUN_171__(0.5000000, default.CollisionRadius), CollisionHeight);
	__NFUN_262__(true, false, false);
	CheckFit();
	CheckPain();
	__NFUN_280__(MaxDropTime, false);
	LinkMesh(default.Mesh);
	__NFUN_260__('dropped');
	SimAnim.bAnimLoop = true;
	__NFUN_117__('Touch');
	return;
}
