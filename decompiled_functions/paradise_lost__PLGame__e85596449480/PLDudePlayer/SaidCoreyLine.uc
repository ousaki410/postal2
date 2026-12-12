Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLDudePlayer.SaidCoreyLine'
function SaidCoreyLine()
{
	local float Duration;

	// End:0x36
	if(__NFUN_180__(DualWieldUseTime, float(0)))
	{
		AWDude(Pawn).HasHeadInjury = 1;
		P2HUD(myHUD).DoWalkHeadInjury();
	}
	__NFUN_280__(Duration, false);
	return;
}
