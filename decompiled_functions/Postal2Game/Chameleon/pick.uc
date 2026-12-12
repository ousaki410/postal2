Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.pick'
function pick()
{
	local @NULL P;

	heads = P2GameInfo(Level.Game).GetChamelHead();
	// End:0x34
	if(__NFUN_129__(bDidSetupBalance))
	{
		SetupBalance();
	}
	// End:0x12C
	if(__NFUN_154__(int(P.ChameleonOnlyHasGender), int(0)))
	{
		// End:0x129
		if(__NFUN_154__(int(ReqGender), int(0)))
		{
			// End:0xDB
			if(__NFUN_177__(TotalPeople, float(0)))
			{
				MaleDiff = __NFUN_175__(__NFUN_172__(float(CurrentBalance.Gender.Males), TotalPeople), __NFUN_172__(float(DesiredBalance.Gender.Males), float(100)));
				FemaleDiff = __NFUN_175__(__NFUN_172__(float(CurrentBalance.Gender.Females), TotalPeople), __NFUN_172__(float(DesiredBalance.Gender.Females), float(100)));				
			}
			else
			{
				MaleDiff = -1.0000000;
				FemaleDiff = -1.0000000;
			}
			// End:0x116
			if(__NFUN_176__(MaleDiff, FemaleDiff))
			{
				ReqGender = RandGender(1, 0.9000000);				
			}
			else
			{
				ReqGender = RandGender(2, 0.9000000);
			}
		}		
	}
	else
	{
		ReqGender = P.ChameleonOnlyHasGender;
	}
	// End:0x18A
	if(__NFUN_154__(int(ReqGender), int(1)))
	{
		CurrentRacial = CurrentBalance.RacialMale;
		DesiredRacial = DesiredBalance.RacialMale;
		TotalGender = float(CurrentBalance.Gender.Males);		
	}
	else
	{
		CurrentRacial = CurrentBalance.RacialFemale;
		DesiredRacial = DesiredBalance.RacialFemale;
		TotalGender = float(CurrentBalance.Gender.Females);
	}
	// End:0x25B
	if(__NFUN_177__(TotalGender, float(0)))
	{
		WhiteDiff = __NFUN_175__(__NFUN_172__(float(CurrentRacial.Whites), TotalGender), __NFUN_172__(float(DesiredRacial.Whites), 100.0000000));
		BlackDiff = __NFUN_175__(__NFUN_172__(float(CurrentRacial.Blacks), TotalGender), __NFUN_172__(float(DesiredRacial.Blacks), 100.0000000));
		MexicanDiff = __NFUN_175__(__NFUN_172__(float(CurrentRacial.Mexicans), TotalGender), __NFUN_172__(float(DesiredRacial.Mexicans), 100.0000000));		
	}
	else
	{
		WhiteDiff = -1.0000000;
		BlackDiff = -1.0000000;
		MexicanDiff = -1.0000000;
	}
	// End:0x2B0
	if(__NFUN_176__(WhiteDiff, BlackDiff))
	{
		// End:0x2A5
		if(__NFUN_176__(WhiteDiff, MexicanDiff))
		{
			ReqRace = 1;			
		}
		else
		{
			ReqRace = 3;
		}		
	}
	else
	{
		// End:0x2CA
		if(__NFUN_176__(BlackDiff, MexicanDiff))
		{
			ReqRace = 2;			
		}
		else
		{
			ReqRace = 3;
		}
	}
	ReqBody = 1;
	// End:0x33A
	if(__NFUN_130__(__NFUN_177__(TotalPeople, float(0)), __NFUN_176__(__NFUN_172__(float(CurrentBalance.OverallFat), TotalPeople), __NFUN_172__(float(DesiredBalance.OverallFat), 100.0000000))))
	{
		// End:0x33A
		if(__NFUN_176__(MyRand(), __NFUN_172__(float(DesiredBalance.OverallFat), 100.0000000)))
		{
			ReqBody = 2;
		}
	}
	// End:0x3AC
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(ReqBody), int(1)), __NFUN_177__(TotalPeople, float(0))), __NFUN_176__(__NFUN_172__(float(CurrentBalance.OverallTall), TotalPeople), __NFUN_172__(float(DesiredBalance.OverallTall), 100.0000000))))
	{
		// End:0x3AC
		if(__NFUN_176__(MyRand(), __NFUN_172__(float(DesiredBalance.OverallTall), 100.0000000)))
		{
			ReqBody = 3;
		}
	}
	bSuccess = TryPick(P, heads, ReqGender, ReqRace, ReqBody, bValidate);
	// End:0x47E
	if(__NFUN_129__(bSuccess))
	{
		// End:0x429
		if(__NFUN_132__(__NFUN_154__(int(ReqBody), int(2)), __NFUN_154__(int(ReqBody), int(3))))
		{
			bSuccess = TryPick(P, heads, ReqGender, ReqRace, 1, false);
		}
		// End:0x47E
		if(__NFUN_129__(bSuccess))
		{
			bSuccess = TryPick(P, heads, ReqGender, 0, 1, false);
			// End:0x47E
			if(__NFUN_129__(bSuccess))
			{
				bSuccess = TryPick(P, heads, 0, 0, 1, false);
			}
		}
	}
	// End:0x504
	if(__NFUN_129__(bSuccess))
	{
		__NFUN_232__(__NFUN_112__("No matching or valid skins were found, using default mesh and no skin for ", string(P)));
		P.SetMySkin(none);
		P.SetMyMesh(DefaultMesh);
	}
	// End:0x5EB
	if(__NFUN_177__(TotalPeople, float(0)))
	{
		// End:0x580
		if(P.bIsFemale)
		{
			// End:0x57D
			if(__NFUN_176__(__NFUN_172__(float(CurrentBalance.OverallFemaleFem), TotalPeople), __NFUN_172__(float(DesiredBalance.OverallFemaleFem), 100.0000000)))
			{
				// End:0x57D
				if(__NFUN_176__(MyRand(), __NFUN_172__(float(DesiredBalance.OverallFemaleFem), 100.0000000)))
				{
					P.bIsFeminine = true;
				}
			}			
		}
		else
		{
			// End:0x5EB
			if(__NFUN_176__(__NFUN_172__(float(CurrentBalance.OverallMaleGay), TotalPeople), __NFUN_172__(float(DesiredBalance.OverallMaleGay), 100.0000000)))
			{
				// End:0x5EB
				if(__NFUN_176__(MyRand(), __NFUN_172__(float(DesiredBalance.OverallMaleGay), 100.0000000)))
				{
					P.bIsFeminine = true;
					P.bIsGay = true;
				}
			}
		}
	}
	// End:0x60F
	if(__NFUN_154__(int(P.ChameleonOnlyHasGender), int(0)))
	{
		UpdateBalance(P);
	}
	return;
}
