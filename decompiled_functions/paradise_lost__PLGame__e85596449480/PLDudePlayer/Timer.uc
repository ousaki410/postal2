Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLDudePlayer.Timer'
event Timer()
{
	super(P2Player).Timer();
	// End:0x4E
	if(__NFUN_130__(__NFUN_180__(DualWieldUseTime, float(0)), __NFUN_119__(PLHud(myHUD), none)))
	{
		AWDude(Pawn).HasHeadInjury = 0;
		P2HUD(myHUD).StopHeadInjury();
	}
	return;
}
