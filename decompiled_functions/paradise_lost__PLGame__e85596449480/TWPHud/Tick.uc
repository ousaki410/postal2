Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPHud.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x0D
	if(__NFUN_114__(OurPlayer, none))
	{
		return;
	}
	// End:0x2F
	if(__NFUN_155__(int(CoreyActive), 0))
	{
		MoveSwirl(coreyinjuries, CoreyActive, DeltaTime);
	}
	super(P2HUD).Tick(DeltaTime);
	return;
}
