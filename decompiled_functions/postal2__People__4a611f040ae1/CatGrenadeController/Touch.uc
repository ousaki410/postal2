Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatGrenadeController.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = P2Pawn(Other);
	// End:0x13D
	if(__NFUN_151__(MyPawn.Health, 0))
	{
		// End:0x7E
		if(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)))
		{
			// End:0x7B
			if(__NFUN_119__(CatGrenadePawn(MyPawn).Grenade, none))
			{
				CatGrenadePawn(MyPawn).Grenade.ExplodeCat();
			}			
		}
		else
		{
			// End:0xE2
			if(__NFUN_130__(__NFUN_119__(AnimalPawn(Other), none), __NFUN_151__(AnimalPawn(Other).Health, 0)))
			{
				// End:0xDF
				if(__NFUN_119__(CatGrenadePawn(MyPawn).Grenade, none))
				{
					CatGrenadePawn(MyPawn).Grenade.ExplodeCat();
				}				
			}
			else
			{
				// End:0x13D
				if(__NFUN_130__(__NFUN_132__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Pickup(Other), none)), __NFUN_177__(__NFUN_225__(Other.Velocity), float(0))))
				{
					DangerPos = Other.Location;
					GotoStateSave('RunAwayFromToucher');
				}
			}
		}
	}
	return;
}
