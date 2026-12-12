Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.ChargeAtTarget.Bump'
event Bump()
{
	local @NULL Other;

	HitMomentum = __NFUN_212__(MyPawn.Velocity, MyPawn.Mass);
	HitMomentum.Z = 0.0000000;
	HitMomentum.Z = __NFUN_171__(__NFUN_225__(HitMomentum), __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.3000000), 0.5000000));
	otherpawn = FPSPawn(Other);
	// End:0x20D
	if(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)))
	{
		// End:0xED
		if(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_129__(__NFUN_132__(__NFUN_132__(otherpawn.bPlayer, otherpawn.__NFUN_303__('AuthorityFigure')), otherpawn.bPersistent))))
		{
			usedam = float(otherpawn.Health);			
		}
		else
		{
			usedam = 50.0000000;
		}
		Other.TakeDamage(int(usedam), MyPawn, Other.Location, HitMomentum, Class'BaseFX.SmashDamage');
		// End:0x19F
		if(__NFUN_119__(P2Pawn(Other), none))
		{
			fCheck = __NFUN_195__();
			// End:0x160
			if(__NFUN_176__(fCheck, 0.4000000))
			{
				GotoStateSave('GoreArea');				
			}
			else
			{
				// End:0x191
				if(__NFUN_132__(__NFUN_176__(fCheck, 0.8000000), MyPawn.bElephantNoRearUp))
				{
					GotoStateSave('StompArea');					
				}
				else
				{
					GotoStateSave('Rearup');
				}
			}			
		}
		else
		{
			// End:0x20D
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_119__(AnimalController(otherpawn.Controller), none)), __NFUN_114__(ElephantController(otherpawn.Controller), none)))
			{
				AnimalController(otherpawn.Controller).StartledBySomething(MyPawn);
				GotoStateSave('StompArea');
			}
		}
	}
	return;
}
