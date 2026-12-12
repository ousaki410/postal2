Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.HookHero'
function HookHero()
{
	local @NULL NewHero;

	// End:0x1C
	if(MyPawn.bCannotTrain)
	{
		Worked = 0;
		return;
	}
	// End:0x124
	if(__NFUN_119__(NewHero, Hero))
	{
		super.HookHero(NewHero);
		// End:0x124
		if(__NFUN_114__(NewHero, Hero))
		{
			// End:0x62
			if(__NFUN_114__(Attacker, NewHero))
			{
				HeroLove = -30;				
			}
			else
			{
				HeroLove = 0;
			}
			MyPawn.bCanTeleportWithPlayer = false;
			// End:0x9A
			if(__NFUN_129__(NewHero.bPlayer))
			{
				ChangeHeroLove(130, 0);				
			}
			else
			{
				diffoffset = __NFUN_171__(P2GameInfo(Level.Game).GetDifficultyOffset(), 0.0200000);
				MyPawn.TakeDamageModifier = __NFUN_175__(0.3500000, diffoffset);
				// End:0x10B
				if(__NFUN_178__(MyPawn.TakeDamageModifier, 0.1000000))
				{
					MyPawn.TakeDamageModifier = 0.1000000;
				}
				MyPawn.bKeepForMovie = true;
			}
			Worked = 1;
		}
	}
	ProspectiveHero = none;
	return;
}
