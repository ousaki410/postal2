Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.RWSController.CheckObservePawnLooks'
function CheckObservePawnLooks()
{
	local @NULL LookAtMe;

	// End:0xA7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(LookAtMe.bPlayer, __NFUN_129__(bToldPlayer)), __NFUN_129__(Level.IsDemoBuild())), __NFUN_129__(P2GameInfoSingle(Level.Game).CorrectDayForErrand("GetPaycheck", "DAY_A", true))), __NFUN_119__(Attacker, LookAtMe)), __NFUN_114__(MyPawn.MyBodyChem, none)))
	{
		SetupTellDude(P2Pawn(LookAtMe));
		return;
	}
	super.CheckObservePawnLooks(LookAtMe);
	return;
}
