Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Chameleon.LogUsage'
function LogUsage()
{
	local int i;

	__NFUN_231__("=========================================================");
	__NFUN_231__("Chameleon Usage Statistics");
	__NFUN_231__("=========================================================");
	__NFUN_231__("");
	__NFUN_231__("Skin usage");
	i = 0;
	J0xB1:

	// End:0x156 [Loop If]
	if(__NFUN_150__(i, 999))
	{
		// End:0x13A
		if(__NFUN_151__(SkinRefCounts[i], 0))
		{
			// End:0x10E
			if(__NFUN_254__(SkinNames[i], 'None'))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__("   ", string(SkinRefCounts[i])), "   (preset)"));				
			}
			else
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("   ", string(SkinRefCounts[i])), "   "), string(SkinNames[i])));
			}
		}
		__NFUN_161__(Count, SkinRefCounts[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB1;
	}
	__NFUN_231__(__NFUN_112__("Sum of all ref counts = ", string(Count)));
	__NFUN_231__("");
	__NFUN_231__("                       Count    Actual   Desired");
	__NFUN_231__(__NFUN_112__("Total..................", string(int(TotalPeople))));
	__NFUN_231__("");
	__NFUN_231__("Gender");
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  Male.................", string(CurrentBalance.Gender.Males)), "       "), string(__NFUN_172__(float(CurrentBalance.Gender.Males), TotalPeople))), "     "), string(__NFUN_172__(float(DesiredBalance.Gender.Males), float(100)))));
	__NFUN_231__("    Race");
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("      White............", string(CurrentBalance.RacialMale.Whites)), "       "), string(__NFUN_172__(float(CurrentBalance.RacialMale.Whites), float(CurrentBalance.Gender.Males)))), "     "), string(__NFUN_172__(float(DesiredBalance.RacialMale.Whites), float(100)))));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("      Black............", string(CurrentBalance.RacialMale.Blacks)), "       "), string(__NFUN_172__(float(CurrentBalance.RacialMale.Blacks), float(CurrentBalance.Gender.Males)))), "     "), string(__NFUN_172__(float(DesiredBalance.RacialMale.Blacks), float(100)))));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("      Mexican..........", string(CurrentBalance.RacialMale.Mexicans)), "       "), string(__NFUN_172__(float(CurrentBalance.RacialMale.Mexicans), float(CurrentBalance.Gender.Males)))), "     "), string(__NFUN_172__(float(DesiredBalance.RacialMale.Mexicans), float(100)))));
	__NFUN_231__(__NFUN_112__("      Other............", string(__NFUN_147__(__NFUN_147__(__NFUN_147__(CurrentBalance.Gender.Males, CurrentBalance.RacialMale.Whites), CurrentBalance.RacialMale.Blacks), CurrentBalance.RacialMale.Mexicans))));
	__NFUN_231__("    Lifestyle Choice");
	__NFUN_231__(__NFUN_112__("      Straight.........", string(__NFUN_147__(CurrentBalance.Gender.Males, CurrentBalance.OverallMaleGay))));
	__NFUN_231__(__NFUN_112__("      Gay..............", string(CurrentBalance.OverallMaleGay)));
	__NFUN_231__("");
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  Female...............", string(CurrentBalance.Gender.Females)), "       "), string(__NFUN_172__(float(CurrentBalance.Gender.Females), TotalPeople))), "     "), string(__NFUN_172__(float(DesiredBalance.Gender.Females), float(100)))));
	__NFUN_231__("    Race");
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("      White............", string(CurrentBalance.RacialFemale.Whites)), "       "), string(__NFUN_172__(float(CurrentBalance.RacialFemale.Whites), float(CurrentBalance.Gender.Females)))), "     "), string(__NFUN_172__(float(DesiredBalance.RacialFemale.Whites), float(100)))));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("      Black............", string(CurrentBalance.RacialFemale.Blacks)), "       "), string(__NFUN_172__(float(CurrentBalance.RacialFemale.Blacks), float(CurrentBalance.Gender.Females)))), "     "), string(__NFUN_172__(float(DesiredBalance.RacialFemale.Blacks), float(100)))));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("      Mexican..........", string(CurrentBalance.RacialFemale.Mexicans)), "       "), string(__NFUN_172__(float(CurrentBalance.RacialFemale.Mexicans), float(CurrentBalance.Gender.Females)))), "     "), string(__NFUN_172__(float(DesiredBalance.RacialFemale.Mexicans), float(100)))));
	__NFUN_231__(__NFUN_112__("      Other............", string(__NFUN_147__(__NFUN_147__(__NFUN_147__(CurrentBalance.Gender.Females, CurrentBalance.RacialFemale.Whites), CurrentBalance.RacialFemale.Blacks), CurrentBalance.RacialFemale.Mexicans))));
	__NFUN_231__("    Type of Lesbian");
	__NFUN_231__(__NFUN_112__("      Butch............", string(__NFUN_147__(CurrentBalance.Gender.Females, CurrentBalance.OverallFemaleFem))));
	__NFUN_231__(__NFUN_112__("      Not..............", string(CurrentBalance.OverallFemaleFem)));
	__NFUN_231__("");
	__NFUN_231__("Body Type");
	__NFUN_231__(__NFUN_112__("  Average..............", string(__NFUN_147__(__NFUN_147__(int(TotalPeople), CurrentBalance.OverallFat), CurrentBalance.OverallTall))));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  Fat..................", string(CurrentBalance.OverallFat)), "       "), string(__NFUN_172__(float(CurrentBalance.OverallFat), TotalPeople))), "     "), string(__NFUN_172__(float(DesiredBalance.OverallFat), float(100)))));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("  Tall.................", string(CurrentBalance.OverallTall)), "       "), string(__NFUN_172__(float(CurrentBalance.OverallTall), TotalPeople))), "     "), string(__NFUN_172__(float(DesiredBalance.OverallTall), float(100)))));
	__NFUN_231__("");
	return;
}
