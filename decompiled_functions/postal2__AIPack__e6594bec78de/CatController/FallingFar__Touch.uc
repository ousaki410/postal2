Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.FallingFar.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = P2Pawn(Other);
	// End:0x8F
	if(__NFUN_119__(otherpawn, none))
	{
		// End:0x8C
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LambController(otherpawn.Controller), none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_119__(MyPawn.Instigator, none)))
		{
			LambController(otherpawn.Controller).InterestIsAnnoyingUs(MyPawn.Instigator, true);
		}		
	}
	else
	{
		anpawn = AnimalPawn(Other);
		// End:0xE0
		if(__NFUN_119__(anpawn, none))
		{
			// End:0xE0
			if(__NFUN_119__(ElephantController(anpawn.Controller), none))
			{
				anpawn.Controller.Bump(MyPawn);
			}
		}
	}
	return;
}
