Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ChameleonPlus.ExtraSetup'
function ExtraSetup()
{
	local @NULL P;

	// End:0x14
	if(P.bNoChamelBoltons)
	{
		return;
	}
	// End:0x21
	if(__NFUN_129__(bUseExtendedBoltons))
	{
		return;
	}
	NextBolton = GetNextBolton(P);
	// End:0x43
	if(__NFUN_154__(NextBolton, -1))
	{
		return;
	}
	i = 0;
	J0x4A:

	// End:0x179C [Loop If]
	if(__NFUN_150__(i, P.RandomizedBoltons.Length))
	{
		// End:0x80
		if(__NFUN_114__(P.RandomizedBoltons[i], none))
		{
			// [Explicit Break]
			goto J0x179C;
		}
		Seed = MyRand();
		dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(P), "Bolton"), string(P.RandomizedBoltons[i].Name)), "chance"), string(P.RandomizedBoltons[i].UseChance)), "seed"), string(Seed)), 'Debug');
		j = 0;
		J0x10C:

		// End:0x202 [Loop If]
		if(__NFUN_150__(j, P.BoltonTagsUsed.Length))
		{
			k = 0;
			J0x12C:

			// End:0x1F8 [Loop If]
			if(__NFUN_150__(k, P.RandomizedBoltons[i].IncludeTags.Length))
			{
				// End:0x1EE
				if(__NFUN_254__(P.BoltonTagsUsed[j], P.RandomizedBoltons[i].IncludeTags[k]))
				{
					dlog(__NFUN_168__("Picking seed 0 based on included tag", string(P.RandomizedBoltons[i].IncludeTags[k])));
					Seed = 0.0000000;
				}
				__NFUN_165__(k);
				// [Loop Continue]
				goto J0x12C;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x10C;
		}
		// End:0x1756
		if(__NFUN_130__(__NFUN_119__(P.RandomizedBoltons[i], none), __NFUN_132__(__NFUN_176__(Seed, P.RandomizedBoltons[i].UseChance), __NFUN_179__(P.RandomizedBoltons[i].UseChance, float(1)))))
		{
			bOk = true;
			// End:0x2DB
			if(__NFUN_130__(__NFUN_155__(P.RandomizedBoltons[i].ValidDates.YearMin, 0), __NFUN_150__(Level.Year, P.RandomizedBoltons[i].ValidDates.YearMin)))
			{
				bOk = false;
			}
			// End:0x342
			if(__NFUN_130__(__NFUN_155__(P.RandomizedBoltons[i].ValidDates.YearMax, 0), __NFUN_151__(Level.Year, P.RandomizedBoltons[i].ValidDates.YearMax)))
			{
				bOk = false;
			}
			// End:0x3A9
			if(__NFUN_130__(__NFUN_155__(P.RandomizedBoltons[i].ValidDates.MonthMin, 0), __NFUN_150__(Level.Month, P.RandomizedBoltons[i].ValidDates.MonthMin)))
			{
				bOk = false;
			}
			// End:0x410
			if(__NFUN_130__(__NFUN_155__(P.RandomizedBoltons[i].ValidDates.MonthMax, 0), __NFUN_151__(Level.Month, P.RandomizedBoltons[i].ValidDates.MonthMax)))
			{
				bOk = false;
			}
			// End:0x477
			if(__NFUN_130__(__NFUN_155__(P.RandomizedBoltons[i].ValidDates.DayMin, 0), __NFUN_150__(Level.Day, P.RandomizedBoltons[i].ValidDates.DayMin)))
			{
				bOk = false;
			}
			// End:0x4DE
			if(__NFUN_130__(__NFUN_155__(P.RandomizedBoltons[i].ValidDates.DayMax, 0), __NFUN_151__(Level.Day, P.RandomizedBoltons[i].ValidDates.DayMax)))
			{
				bOk = false;
			}
			// End:0x569
			if(__NFUN_130__(__NFUN_130__(__NFUN_255__(P.RandomizedBoltons[i].ValidHoliday, 'None'), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), __NFUN_129__(P2GameInfoSingle(Level.Game).IsHoliday(P.RandomizedBoltons[i].ValidHoliday))))
			{
				bOk = false;
			}
			// End:0x5F2
			if(__NFUN_130__(__NFUN_130__(__NFUN_255__(P.RandomizedBoltons[i].InvalidHoliday, 'None'), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).IsHoliday(P.RandomizedBoltons[i].InvalidHoliday)))
			{
				bOk = false;
			}
			// End:0x6BF
			if(__NFUN_255__(P.RandomizedBoltons[i].RareTag, 'None'))
			{
				j = 0;
				J0x620:

				// End:0x6BF [Loop If]
				if(__NFUN_150__(j, UsedRares.Length))
				{
					dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "rare tag"), string(P.RandomizedBoltons[i].RareTag)), "vs"), string(UsedRares[j])));
					// End:0x6B5
					if(__NFUN_254__(P.RandomizedBoltons[i].RareTag, UsedRares[j]))
					{
						bOk = false;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x620;
				}
			}
			dlog(__NFUN_168__(string(bOk), "Checking bolton tags"), 'Debug');
			j = 0;
			J0x6F1:

			// End:0x791 [Loop If]
			if(__NFUN_150__(j, P.BoltonTagsUsed.Length))
			{
				k = 0;
				J0x711:

				// End:0x787 [Loop If]
				if(__NFUN_150__(k, P.RandomizedBoltons[i].ExcludeTags.Length))
				{
					// End:0x77D
					if(__NFUN_254__(P.BoltonTagsUsed[j], P.RandomizedBoltons[i].ExcludeTags[k]))
					{
						bOk = false;
					}
					__NFUN_165__(k);
					// [Loop Continue]
					goto J0x711;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x6F1;
			}
			dlog(__NFUN_168__(string(bOk), "Checking whitelist skins"), 'Debug');
			// End:0x878
			if(__NFUN_151__(P.RandomizedBoltons[i].IncludeSkins.Length, 0))
			{
				bWhitelisted = false;
				j = 0;
				J0x7F3:

				// End:0x865 [Loop If]
				if(__NFUN_150__(j, P.RandomizedBoltons[i].IncludeSkins.Length))
				{
					// End:0x85B
					if(__NFUN_114__(P.Skins[0], P.RandomizedBoltons[i].IncludeSkins[j]))
					{
						bWhitelisted = true;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x7F3;
				}
				// End:0x878
				if(__NFUN_129__(bWhitelisted))
				{
					bOk = false;
				}
			}
			dlog(__NFUN_168__(string(bOk), "Check blacklist skins"), 'Debug');
			j = 0;
			J0x8AB:

			// End:0x91D [Loop If]
			if(__NFUN_150__(j, P.RandomizedBoltons[i].ExcludeSkins.Length))
			{
				// End:0x913
				if(__NFUN_114__(P.Skins[0], P.RandomizedBoltons[i].ExcludeSkins[j]))
				{
					bOk = false;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x8AB;
			}
			j = 0;
			J0x924:

			// End:0x994 [Loop If]
			if(__NFUN_150__(j, P.RandomizedBoltons[i].ExcludedMeshes.Length))
			{
				// End:0x98A
				if(__NFUN_114__(P.Mesh, P.RandomizedBoltons[i].ExcludedMeshes[j]))
				{
					bOk = false;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x924;
			}
			dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Body Type Check"), string(P.RandomizedBoltons[i].BodyType)), "vs"), string(P.MyBody)));
			// End:0xA54
			if(__NFUN_130__(__NFUN_155__(int(P.RandomizedBoltons[i].BodyType), int(0)), __NFUN_155__(int(P.RandomizedBoltons[i].BodyType), int(P.MyBody))))
			{
				bOk = false;
			}
			dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Gender Check"), string(P.RandomizedBoltons[i].Gender)), "vs"), string(P.MyGender)));
			// End:0xB11
			if(__NFUN_130__(__NFUN_155__(int(P.RandomizedBoltons[i].Gender), int(0)), __NFUN_155__(int(P.RandomizedBoltons[i].Gender), int(P.MyGender))))
			{
				bOk = false;
			}
			dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Race Check"), string(P.RandomizedBoltons[i].Race)), "vs"), string(P.MyRace)));
			// End:0xBCC
			if(__NFUN_130__(__NFUN_155__(int(P.RandomizedBoltons[i].Race), int(0)), __NFUN_155__(int(P.RandomizedBoltons[i].Race), int(P.MyRace))))
			{
				bOk = false;
			}
			dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Lifestyle Check"), string(P.RandomizedBoltons[i].Lifestyle)), "vs"), string(P.bIsGay)));
			// End:0xCD5
			if(__NFUN_130__(__NFUN_155__(int(P.RandomizedBoltons[i].Lifestyle), int(0)), __NFUN_132__(__NFUN_130__(__NFUN_154__(int(P.RandomizedBoltons[i].Lifestyle), int(1)), P.bIsGay), __NFUN_130__(__NFUN_154__(int(P.RandomizedBoltons[i].Lifestyle), int(2)), __NFUN_129__(P.bIsGay)))))
			{
				bOk = false;
			}
			// End:0xDEF
			if(__NFUN_151__(P.RandomizedBoltons[i].AllowedHeads.Length, 0))
			{
				bFound = false;
				j = 0;
				J0xD08:

				// End:0xDDC [Loop If]
				if(__NFUN_150__(j, P.RandomizedBoltons[i].AllowedHeads.Length))
				{
					dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Allowed heads check"), string(P.HeadMesh)), "vs"), string(P.RandomizedBoltons[i].AllowedHeads[j])));
					// End:0xDD2
					if(__NFUN_114__(P.HeadMesh, P.RandomizedBoltons[i].AllowedHeads[j]))
					{
						bFound = true;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0xD08;
				}
				// End:0xDEF
				if(__NFUN_129__(bFound))
				{
					bOk = false;
				}
			}
			// End:0xF0B
			if(__NFUN_151__(P.RandomizedBoltons[i].IncludedMeshes.Length, 0))
			{
				bFound = false;
				j = 0;
				J0xE22:

				// End:0xEF8 [Loop If]
				if(__NFUN_150__(j, P.RandomizedBoltons[i].IncludedMeshes.Length))
				{
					dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Included Meshes check"), string(P.Mesh)), "vs"), string(P.RandomizedBoltons[i].IncludedMeshes[j])));
					// End:0xEEE
					if(__NFUN_114__(P.Mesh, P.RandomizedBoltons[i].IncludedMeshes[j]))
					{
						bFound = true;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0xE22;
				}
				// End:0xF0B
				if(__NFUN_129__(bFound))
				{
					bOk = false;
				}
			}
			j = 0;
			J0xF12:

			// End:0xFE7 [Loop If]
			if(__NFUN_150__(j, P.RandomizedBoltons[i].ExcludedHeads.Length))
			{
				dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(bOk), "Excluded Heads check"), string(P.HeadMesh)), "vs"), string(P.RandomizedBoltons[i].ExcludedHeads[j])));
				// End:0xFDD
				if(__NFUN_114__(P.HeadMesh, P.RandomizedBoltons[i].ExcludedHeads[j]))
				{
					bOk = false;
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0xF12;
			}
			// End:0x10D2
			if(__NFUN_130__(P.RandomizedBoltons[i].SpecialFlags.bLargeAndBulky, __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_154__(int(P.PawnInitialState), int(11)), __NFUN_119__(CashierController(P.Controller), none)), __NFUN_154__(int(P.PawnInitialState), int(7))), __NFUN_154__(int(P.PawnInitialState), int(8))), __NFUN_154__(int(P.PawnInitialState), int(9))), __NFUN_154__(int(P.PawnInitialState), int(10))), __NFUN_154__(int(P.PawnInitialState), int(13)))))
			{
				bOk = false;
			}
			// End:0x1756
			if(bOk)
			{
				dlog("Okay to go, assign the bolton.", 'Debug');
				j = int(__NFUN_171__(MyRand(), float(P.RandomizedBoltons[i].Boltons.Length)));
				P.Boltons[NextBolton].Bone = P.RandomizedBoltons[i].Boltons[j].Bone;
				P.Boltons[NextBolton].Mesh = P.RandomizedBoltons[i].Boltons[j].Mesh;
				P.Boltons[NextBolton].StaticMesh = P.RandomizedBoltons[i].Boltons[j].StaticMesh;
				P.Boltons[NextBolton].Skin = P.RandomizedBoltons[i].Boltons[j].Skin;
				P.Boltons[NextBolton].bCanDrop = P.RandomizedBoltons[i].Boltons[j].bCanDrop;
				P.Boltons[NextBolton].bInActive = P.RandomizedBoltons[i].Boltons[j].bInActive;
				P.Boltons[NextBolton].bAttachToHead = P.RandomizedBoltons[i].Boltons[j].bAttachToHead;
				P.Boltons[NextBolton].DrawScale = P.RandomizedBoltons[i].Boltons[j].DrawScale;
				// End:0x13A0
				if(__NFUN_255__(P.RandomizedBoltons[i].RareTag, 'None'))
				{
					UsedRares.Insert(0, 1);
					UsedRares[0] = P.RandomizedBoltons[i].RareTag;
				}
				P.BoltonTagsUsed.Length = __NFUN_146__(P.BoltonTagsUsed.Length, 1);
				P.BoltonTagsUsed[__NFUN_147__(P.BoltonTagsUsed.Length, 1)] = P.RandomizedBoltons[i].Tag;
				// End:0x1449
				if(P.RandomizedBoltons[i].SpecialFlags.bLargeAndBulky)
				{
					P.bNoExtendedAnims = true;
					P.bCellUser = false;
				}
				// End:0x14A6
				if(__NFUN_255__(P.RandomizedBoltons[i].SpecialFlags.SpecialHoldWalkAnim, 'None'))
				{
					P.SpecialHoldWalkAnim = P.RandomizedBoltons[i].SpecialFlags.SpecialHoldWalkAnim;
				}
				// End:0x1503
				if(__NFUN_255__(P.RandomizedBoltons[i].SpecialFlags.SpecialHoldStandAnim, 'None'))
				{
					P.SpecialHoldStandAnim = P.RandomizedBoltons[i].SpecialFlags.SpecialHoldStandAnim;
				}
				// End:0x1562
				if(P.RandomizedBoltons[i].SpecialFlags.bValentine)
				{
					P.bValentine = true;
					P.HoldingVase = NextBolton;
					P.Talkative = 1.0000000;
				}
				// End:0x1599
				if(P.RandomizedBoltons[i].SpecialFlags.bHalloween)
				{
					P.bHalloween = true;
				}
				// End:0x15D3
				if(P.RandomizedBoltons[i].SpecialFlags.bCigarette)
				{
					P.HoldingCigarette = NextBolton;
				}
				// End:0x1667
				if(P.RandomizedBoltons[i].SpecialFlags.bIsHelmet)
				{
					__NFUN_183__(AWPerson(P).TakesSledgeDamage, 4.0000000);
					__NFUN_183__(P.TakesShotgunHeadShot, 4.0000000);
					__NFUN_183__(P.TakesRifleHeadShot, 2.0000000);
					__NFUN_183__(P.TakesShovelHeadShot, 4.0000000);
					__NFUN_183__(P.TakesPistolHeadShot, 4.0000000);
				}
				// End:0x16B8
				if(__NFUN_119__(P.RandomizedBoltons[i].BodySkin, none))
				{
					P.Skins[0] = P.RandomizedBoltons[i].BodySkin;
				}
				// End:0x1707
				if(__NFUN_119__(P.RandomizedBoltons[i].HeadSkin, none))
				{
					P.HeadSkin = P.RandomizedBoltons[i].HeadSkin;
				}
				// End:0x1756
				if(__NFUN_119__(P.RandomizedBoltons[i].HeadMesh, none))
				{
					P.HeadMesh = P.RandomizedBoltons[i].HeadMesh;
				}
			}
		}
		NextBolton = GetNextBolton(P);
		// End:0x1779
		if(__NFUN_154__(NextBolton, -1))
		{
			// [Explicit Break]
			goto J0x179C;
		}
		// End:0x178B
		if(__NFUN_151__(LoopCount, 1000))
		{
			// [Explicit Break]
			goto J0x179C;
		}
		__NFUN_165__(LoopCount);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4A;
	}
	J0x179C:

	// End:0x198F
	if(__NFUN_114__(P.DialogClass, none))
	{
		// End:0x1829
		if(__NFUN_154__(int(P.MyRace), int(2)))
		{
			// End:0x17F9
			if(__NFUN_154__(int(P.MyGender), int(2)))
			{
				P.DialogClass = Class'BasePeople.DialogFemaleBlack';				
			}
			else
			{
				// End:0x1826
				if(__NFUN_154__(int(P.MyGender), int(1)))
				{
					P.DialogClass = Class'BasePeople.DialogMaleBlack';
				}
			}			
		}
		else
		{
			// End:0x18A2
			if(__NFUN_154__(int(P.MyRace), int(3)))
			{
				// End:0x1872
				if(__NFUN_154__(int(P.MyGender), int(2)))
				{
					P.DialogClass = Class'BasePeople.DialogFemaleMex';					
				}
				else
				{
					// End:0x189F
					if(__NFUN_154__(int(P.MyGender), int(1)))
					{
						P.DialogClass = Class'BasePeople.DialogMaleMex';
					}
				}				
			}
			else
			{
				// End:0x198F
				if(__NFUN_154__(int(P.MyRace), int(1)))
				{
					// End:0x1912
					if(__NFUN_154__(int(P.MyGender), int(2)))
					{
						// End:0x18FB
						if(__NFUN_178__(MyRand(), 0.5000000))
						{
							P.DialogClass = Class'BasePeople.DialogFemaleAlt';							
						}
						else
						{
							P.DialogClass = Class'BasePeople.DialogFemale';
						}						
					}
					else
					{
						// End:0x198F
						if(__NFUN_154__(int(P.MyGender), int(1)))
						{
							// End:0x1954
							if(P.bIsGay)
							{
								P.DialogClass = Class'BasePeople.DialogGay';								
							}
							else
							{
								// End:0x197B
								if(__NFUN_178__(MyRand(), 0.5000000))
								{
									P.DialogClass = Class'BasePeople.DialogMaleAlt';									
								}
								else
								{
									P.DialogClass = Class'BasePeople.DialogMale';
								}
							}
						}
					}
				}
			}
		}
	}
	// End:0x19BD
	if(__NFUN_114__(P.Skins[0], ColemansCrewSkin))
	{
		P.DialogClass = Class'BasePeople.DialogMaleBlack';
	}
	return;
}
