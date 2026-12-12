Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.UpdateBalance'
function UpdateBalance()
{
	local @NULL P;

	// End:0xE1
	if(P.bIsFemale)
	{
		__NFUN_165__(CurrentBalance.Gender.Females);
		// End:0x49
		if(P.bIsBlack)
		{
			__NFUN_165__(CurrentBalance.RacialFemale.Blacks);			
		}
		else
		{
			// End:0x6F
			if(P.bIsMexican)
			{
				__NFUN_165__(CurrentBalance.RacialFemale.Mexicans);				
			}
			else
			{
				// End:0xC0
				if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.bIsAsian), __NFUN_129__(P.bIsHindu)), __NFUN_129__(P.bIsFanatic)))
				{
					__NFUN_165__(CurrentBalance.RacialFemale.Whites);
				}
			}
		}
		// End:0xDE
		if(P.bIsFeminine)
		{
			__NFUN_165__(CurrentBalance.OverallFemaleFem);
		}		
	}
	else
	{
		__NFUN_165__(CurrentBalance.Gender.Males);
		// End:0x118
		if(P.bIsBlack)
		{
			__NFUN_165__(CurrentBalance.RacialMale.Blacks);			
		}
		else
		{
			// End:0x13E
			if(P.bIsMexican)
			{
				__NFUN_165__(CurrentBalance.RacialMale.Mexicans);				
			}
			else
			{
				// End:0x18F
				if(__NFUN_130__(__NFUN_130__(__NFUN_129__(P.bIsAsian), __NFUN_129__(P.bIsHindu)), __NFUN_129__(P.bIsFanatic)))
				{
					__NFUN_165__(CurrentBalance.RacialMale.Whites);
				}
			}
		}
		// End:0x1AD
		if(P.bIsFeminine)
		{
			__NFUN_165__(CurrentBalance.OverallMaleGay);
		}
	}
	// End:0x1CB
	if(P.bIsFat)
	{
		__NFUN_165__(CurrentBalance.OverallFat);
	}
	// End:0x1E9
	if(P.bIsTall)
	{
		__NFUN_165__(CurrentBalance.OverallTall);
	}
	__NFUN_184__(TotalPeople, 1.0000000);
	return;
}
