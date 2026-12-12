Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.FallingFar.Touch'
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
