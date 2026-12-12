Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer.DudeAskForMoney'
function DudeAskForMoney()
{
	local @NULL AskPoint;

	// End:0x49
	if(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_132__(InterestPawn.__NFUN_281__('Dying'), __NFUN_129__(InterestPawn.Controller.__NFUN_281__('CheckToDonate')))))
	{
		InterestPawn = none;
	}
	// End:0x61
	if(__NFUN_132__(__NFUN_119__(InterestPawn, none), bDealingWithCashier))
	{
		return;
	}
	keepdist = __NFUN_171__(2.0000000, AskRadius);
	CheckP = FPSPawn(HitActor);
	// End:0xC3
	if(__NFUN_119__(CheckP, none))
	{
		// End:0xC3
		if(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)))
		{
			keepp = FPSPawn(HitActor);
		}
	}
	// End:0x1B3
	if(__NFUN_114__(keepp, none))
	{
		// End:0x1B2
		foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, AskRadius, AskPoint)
		{
			// End:0x1B1
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_177__(__NFUN_219__(__NFUN_226__(__NFUN_216__(CheckP.Location, MyPawn.Location)), Vector(MyPawn.Rotation)), 0.2000000)))
			{
				CheckDist = __NFUN_225__(__NFUN_216__(CheckP.Location, AskPoint));
				// End:0x1B1
				if(__NFUN_177__(keepdist, CheckDist))
				{
					keepdist = CheckDist;
					keepp = CheckP;
				}
			}			
		}		
	}
	// End:0x39F
	if(__NFUN_119__(PhotoWeapon(Pawn.Weapon), none))
	{
		// End:0x1DD
		if(__NFUN_154__(useline, -2))
		{
			return;
		}
		switch(Pawn.Weapon.AmmoType.AmmoAmount)
		{
			// End:0x232
			case 1:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude1);
				// End:0x39C
				break;
			// End:0x266
			case 2:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude2);
				// End:0x39C
				break;
			// End:0x29A
			case 3:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude3);
				// End:0x39C
				break;
			// End:0x2CE
			case 4:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude4);
				// End:0x39C
				break;
			// End:0x302
			case 5:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude5);
				// End:0x39C
				break;
			// End:0x336
			case 6:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude6);
				// End:0x39C
				break;
			// End:0x36A
			case 7:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude7);
				// End:0x39C
				break;
			// End:0xFFFF
			default:
				SayTime = MyPawn.Say(MyPawn.myDialog.lPhoto_Dude8);
				// End:0x39C
				break;
				break;
		}		
	}
	else
	{
		// End:0x3E2
		if(__NFUN_119__(keepp, none))
		{
			personc = PersonController(keepp.Controller);
			// End:0x3E2
			if(__NFUN_119__(personc, none))
			{
				useline = personc.DonatedBotherCount;
			}
		}
		switch(useline)
		{
			// End:0x3F3
			case -2:
				return;
			// End:0x3FB
			case -1:
			// End:0x476
			case 0:
				// End:0x447
				if(__NFUN_119__(CanWeapon(Pawn.Weapon), none))
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Can1);					
				}
				else
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition1);
				}
				// End:0x570
				break;
			// End:0x4F1
			case 1:
				// End:0x4C2
				if(__NFUN_119__(CanWeapon(Pawn.Weapon), none))
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Can2);					
				}
				else
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition2);
				}
				// End:0x570
				break;
			// End:0x56D
			case 2:
				// End:0x53E
				if(__NFUN_119__(CanWeapon(Pawn.Weapon), none))
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Can3);					
				}
				else
				{
					SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition3);
				}
				// End:0x570
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	__NFUN_280__(__NFUN_174__(SayTime, 1.0000000), false);
	bStillTalking = true;
	// End:0x5AC
	if(__NFUN_119__(keepp, none))
	{
		lambc = LambController(keepp.Controller);
	}
	// End:0x5D3
	if(__NFUN_119__(lambc, none))
	{
		lambc.RespondToTalker(MyPawn, none, 1, StateChange);
	}
	return;
}
