Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.RunningScared.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = P2Pawn(Other);
	// End:0x141
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_119__(otherpawn.Controller, none)), __NFUN_129__(otherpawn.bPlayer)), __NFUN_151__(otherpawn.Health, 0)))
	{
		// End:0x13E
		if(__NFUN_119__(PersonController(otherpawn.Controller), none))
		{
			// End:0xD7
			if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.1600000), __NFUN_132__(otherpawn.__NFUN_303__('cop'), otherpawn.__NFUN_303__('AuthorityFigure'))))
			{
				otherpawn.Say(otherpawn.myDialog.lHateCat);				
			}
			else
			{
				// End:0x13E
				if(__NFUN_178__(__NFUN_195__(), 0.0300000))
				{
					// End:0x118
					if(__NFUN_178__(__NFUN_195__(), 0.5000000))
					{
						otherpawn.Say(otherpawn.myDialog.lCallCat);						
					}
					else
					{
						otherpawn.Say(otherpawn.myDialog.lHateCat);
					}
				}
			}
		}		
	}
	else
	{
		anpawn = AnimalPawn(Other);
		// End:0x192
		if(__NFUN_119__(anpawn, none))
		{
			// End:0x192
			if(__NFUN_119__(ElephantController(anpawn.Controller), none))
			{
				anpawn.Controller.Bump(MyPawn);
			}
		}
	}
	return;
}
