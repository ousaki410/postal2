Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.DudeAskForMoney'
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
	// End:0x1F6
	if(__NFUN_119__(keepp, none))
	{
		personc = PersonController(keepp.Controller);
		// End:0x1F6
		if(__NFUN_119__(personc, none))
		{
			useline = personc.DonatedBotherCount;
		}
	}
	switch(useline)
	{
		// End:0x207
		case -2:
			return;
		// End:0x20F
		case -1:
		// End:0x242
		case 0:
			SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition1);
			// End:0x2AC
			break;
		// End:0x275
		case 1:
			SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition2);
			// End:0x2AC
			break;
		// End:0x2A9
		case 2:
			SayTime = MyPawn.Say(MyPawn.myDialog.lDude_Petition3);
			// End:0x2AC
			break;
		// End:0xFFFF
		default:
			break;
	}
	__NFUN_280__(__NFUN_174__(SayTime, 1.0000000), false);
	bStillTalking = true;
	// End:0x2E8
	if(__NFUN_119__(keepp, none))
	{
		lambc = LambController(keepp.Controller);
	}
	// End:0x30F
	if(__NFUN_119__(lambc, none))
	{
		lambc.RespondToTalker(MyPawn, none, 1, StateChange);
	}
	return;
}
