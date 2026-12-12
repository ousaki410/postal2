Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer.SaidCoreyLine'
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
