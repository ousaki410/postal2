Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.GetReadyToReactToDanger'
function GetReadyToReactToDanger()
{
	local Class dangerhere;

	// End:0x28
	if(__NFUN_132__(MyPawn.bIgnoresSenses, MyPawn.bIgnoresHearing))
	{
		return;
	}
	// End:0x36F
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Hero, none), __NFUN_151__(HeroLove, 0)), __NFUN_119__(CreatorPawn, none)))
	{
		// End:0xEC
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(PersonController(CreatorPawn.Controller), none), __NFUN_114__(PersonController(CreatorPawn.Controller).Attacker, Hero)), __NFUN_130__(__NFUN_119__(AnimalController(CreatorPawn.Controller), none), __NFUN_114__(AnimalController(CreatorPawn.Controller).Attacker, Hero))))
		{
			SetAttacker(CreatorPawn);
			GotoStateSave('AttackTarget');
			return;			
		}
		else
		{
			// End:0x26C
			if(__NFUN_114__(CreatorPawn, Hero))
			{
				// End:0x197
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonController(Hero.Controller), none), __NFUN_119__(PersonController(Hero.Controller).Attacker, none)), __NFUN_151__(PersonController(Hero.Controller).Attacker.Health, 0)))
				{
					SetAttacker(PersonController(Hero.Controller).Attacker);
					GotoStateSave('AttackTarget');
					return;					
				}
				else
				{
					// End:0x26C
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(Hero.Controller), none), __NFUN_119__(FPSPawn(P2Player(Hero.Controller).Enemy), none)), __NFUN_129__(FPSPawn(P2Player(Hero.Controller).Enemy).bPlayerIsFriend)), __NFUN_151__(P2Player(Hero.Controller).Enemy.Health, 0)))
					{
						SetAttacker(FPSPawn(P2Player(Hero.Controller).Enemy));
						GotoStateSave('AttackTarget');
						return;
					}
				}
			}
		}
		// End:0x36F
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(Hero.Controller), none), P2Player(Hero.Controller).IsAnimalFriend(CreatorPawn)), __NFUN_119__(AnimalController(CreatorPawn.Controller), none)), __NFUN_119__(AnimalController(CreatorPawn.Controller).Attacker, none)), __NFUN_119__(AnimalController(CreatorPawn.Controller).Attacker, Hero)), __NFUN_129__(AnimalController(CreatorPawn.Controller).Attacker.bPlayerIsFriend)))
		{
			SetAttacker(AnimalController(CreatorPawn.Controller).Attacker);
			GotoStateSave('AttackTarget');
			return;
		}
	}
	DangerPos = blipLoc;
	// End:0x3D7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(dangerhere.default.bCreatorIsAttacker, MyPawn.bGunCrazy), __NFUN_119__(dangerhere, Class'MoreGame.AnimalAttackMarker')), __NFUN_119__(CreatorPawn, none)))
	{
		SetAttacker(CreatorPawn);
		GotoStateSave('AttackTarget');		
	}
	else
	{
		// End:0x43A
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CreatorPawn, none), __NFUN_123__(MyPawn.HateGangTag, "")), __NFUN_122__(CreatorPawn.Gang, MyPawn.HateGangTag)))
		{
			SetAttacker(P2Pawn(CreatorPawn));
			GotoStateSave('AttackTarget');			
		}
		else
		{
			BarkOrStare(CreatorPawn);
		}
	}
	StateChange = 1;
	return;
	return;
}
