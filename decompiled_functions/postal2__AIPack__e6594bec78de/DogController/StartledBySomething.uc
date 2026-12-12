Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.StartledBySomething'
function StartledBySomething()
{
	local @NULL Meanie;

	// End:0x1F
	if(__NFUN_119__(Meanie, none))
	{
		DangerPos = Meanie.Location;
	}
	// End:0x87
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Meanie, none), __NFUN_123__(MyPawn.HateGangTag, "")), __NFUN_122__(FPSPawn(Meanie).Gang, MyPawn.HateGangTag)))
	{
		SetAttacker(P2Pawn(Meanie));
		GotoStateSave('AttackTarget');		
	}
	else
	{
		BarkOrStare(FPSPawn(Meanie));
	}
	return;
}
