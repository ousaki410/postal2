Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.AddDefaultInventory'
function AddDefaultInventory()
{
	local int i;

	xManager = P2GameInfoSingle(Level.Game).xManager;
	// End:0x5E
	if(__NFUN_132__(P2GameInfoSingle(Level.Game).InClassicMode(), xManager.bAlwaysOGWeapons))
	{
		ClassicWeapons = true;
	}
	// End:0x1029
	if(__NFUN_129__(bGotDefaultInventory))
	{
		// End:0x10D
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bPlayer, Level.Game.bIsSingleplayer), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).VerifySeqTime()), Controller.bIsPlayer))
		{
			thisinv = CreateInventory(HandsClassEnhanced);
			HandsClass = Class<P2Weapon>(thisinv.Class);			
		}
		else
		{
			thisinv = CreateInventory(HandsClassNormal);
		}
		// End:0x153
		if(__NFUN_151__(MaxMoneyToStart, 0))
		{
			pinv = P2PowerupInv(CreateInventoryByClass(Class'Inventory.MoneyInv'));
			pinv.SetAmount(MaxMoneyToStart);
		}
		bHasMeleeWeapon = false;
		// End:0x328
		if(__NFUN_132__(__NFUN_130__(__NFUN_130__(bAllowRandomGuns, xManager.bRandomGuns), __NFUN_129__(ClassicWeapons)), bForceRandomGuns))
		{
			// End:0x328
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bPlayer), __NFUN_155__(RandomGuns.Length, 0)), __NFUN_155__(BaseEquipment.Length, 0)))
			{
				i = 0;
				J0x1BE:

				// End:0x328 [Loop If]
				if(__NFUN_150__(i, BaseEquipment.Length))
				{
					// End:0x31E
					if(__NFUN_119__(BaseEquipment[i].WeaponClass, none))
					{
						j = 0;
						J0x1EB:

						// End:0x31E [Loop If]
						if(__NFUN_150__(j, RandomGuns.Length))
						{
							// End:0x314
							if(__NFUN_114__(BaseEquipment[i].WeaponClass, RandomGuns[j].DefaultWeapon))
							{
								randchance = RandomGuns[j].Chance;
								// End:0x314
								if(__NFUN_178__(__NFUN_195__(), randchance))
								{
									randpick = RandomGuns[j].Replacements.Length;
									randpick = __NFUN_167__(randpick);
									// End:0x2AB
									if(__NFUN_119__(RandomGuns[j].Replacements[randpick].RandomWeapon, none))
									{
										p2weapclass = RandomGuns[j].Replacements[randpick].RandomWeapon;										
									}
									else
									{
										// End:0x2FE
										if(__NFUN_123__(RandomGuns[j].Replacements[randpick].RandomWeaponStr, ""))
										{
											p2weapclass = Class<P2Weapon>(DynamicLoadObject(RandomGuns[j].Replacements[randpick].RandomWeaponStr, Class'Core.Class'));
										}
									}
									BaseEquipment[i].WeaponClass = p2weapclass;
								}
							}
							__NFUN_165__(j);
							// [Loop Continue]
							goto J0x1EB;
						}
					}
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x1BE;
				}
			}
		}
		// End:0x344
		if(__NFUN_130__(ClassicWeapons, __NFUN_129__(bPlayer)))
		{
			ReplaceToClassicInventory();
		}
		// End:0x3E0
		if(__NFUN_130__(P2GameInfo(Level.Game).InMeeleMode(), __NFUN_129__(bPlayer)))
		{
			i = 0;
			J0x378:

			// End:0x3E0 [Loop If]
			if(__NFUN_150__(i, BaseEquipment.Length))
			{
				// End:0x3D6
				if(__NFUN_119__(BaseEquipment[i].WeaponClass, none))
				{
					p2weapclass = Class<P2Weapon>(BaseEquipment[i].WeaponClass);
					// End:0x3D6
					if(__NFUN_119__(p2weapclass, none))
					{
						BaseEquipment[i].WeaponClass = none;
					}
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x378;
			}
		}
		// End:0x4BD
		if(bAllowBareHands)
		{
			// End:0x4BD
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_179__(Cajones, 0.4000000), __NFUN_150__(BaseEquipment.Length, 2)), __NFUN_129__(P2GameInfo(Level.Game).InLiebermode())), __NFUN_129__(Controller.__NFUN_303__('MuggerController'))), __NFUN_129__(__NFUN_303__('Gary'))), __NFUN_129__(__NFUN_303__('AWGary'))), __NFUN_129__(__NFUN_303__('AWScaredGary'))), __NFUN_180__(Level.TimeSeconds, float(0))))
			{
				BaseEquipment.Insert(0, 1);
				BaseEquipment[0].WeaponClass = Class'Inventory.FistsWeapon';
				CloseWeaponIndex = 0;
				FarWeaponIndex = 1;
				WeapChangeDist = 100.0000000;
			}
		}
		i = 0;
		J0x4C4:

		// End:0x6B4 [Loop If]
		if(__NFUN_150__(i, BaseEquipment.Length))
		{
			// End:0x6AA
			if(__NFUN_119__(BaseEquipment[i].WeaponClass, none))
			{
				p2weapclass = Class<P2Weapon>(BaseEquipment[i].WeaponClass);
				// End:0x5D7
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(p2weapclass, none), P2GameInfo(Level.Game).InLiebermode()), __NFUN_153__(int(p2weapclass.default.ViolenceRank), int(Class'Inventory.PistolWeapon'.default.ViolenceRank))), __NFUN_129__(bPlayer)))
				{
					// End:0x58A
					if(__NFUN_114__(Class, Class'BasePeople.Police'))
					{
						BaseEquipment[i].WeaponClass = none;						
					}
					else
					{
						// End:0x5A8
						if(bHasMeleeWeapon)
						{
							BaseEquipment[i].WeaponClass = none;							
						}
						else
						{
							BaseEquipment[i].WeaponClass = Class<P2Weapon>(DynamicLoadObject(RandomLieberWeapons[__NFUN_167__(RandomLieberWeapons.Length)], Class'Core.Class'));
						}
					}
				}
				// End:0x6AA
				if(__NFUN_119__(BaseEquipment[i].WeaponClass, none))
				{
					thisinv = CreateInventoryByClass(BaseEquipment[i].WeaponClass);
					// End:0x63A
					if(__NFUN_130__(__NFUN_119__(P2Weapon(thisinv), none), P2Weapon(thisinv).bMeleeWeapon))
					{
						bHasMeleeWeapon = true;
					}
					// End:0x6AA
					if(__NFUN_119__(FootWeapon(thisinv), none))
					{
						MyFoot = P2Weapon(thisinv);
						MyFoot.__NFUN_113__('Idle');
						MyFoot.bJustMade = false;
						// End:0x69A
						if(__NFUN_119__(Controller, none))
						{
							Controller.NotifyAddInventory(MyFoot);
						}
						ClientSetFoot(P2Weapon(thisinv));
					}
				}
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4C4;
		}
		// End:0x759
		if(__NFUN_130__(P2GameInfo(Level.Game).InMeeleMode(), __NFUN_129__(bPlayer)))
		{
			CreateInventoryForDifficulty(RandomMeleeWeapons[__NFUN_167__(RandomMeleeWeapons.Length)]);
			// End:0x70F
			if(__NFUN_176__(PainThreshold, 1.0000000))
			{
				PainThreshold = 1.0000000;
			}
			// End:0x729
			if(__NFUN_176__(Cajones, 1.0000000))
			{
				Cajones = 1.0000000;
			}
			TestBlockMeleeFreq = RandRange(0.2500000, 0.5000000);
			// End:0x759
			if(__NFUN_176__(BlockMeleeFreq, TestBlockMeleeFreq))
			{
				BlockMeleeFreq = TestBlockMeleeFreq;
			}
		}
		// End:0x7FE
		if(__NFUN_130__(P2GameInfo(Level.Game).InHestonmode(), __NFUN_129__(bPlayer)))
		{
			CreateInventoryForDifficulty(RandomHestonWeapons[__NFUN_167__(RandomHestonWeapons.Length)]);
			// End:0x7B4
			if(__NFUN_176__(PainThreshold, 1.0000000))
			{
				PainThreshold = 1.0000000;
			}
			// End:0x7CE
			if(__NFUN_176__(Cajones, 1.0000000))
			{
				Cajones = 1.0000000;
			}
			TestBlockMeleeFreq = RandRange(0.2500000, 0.5000000);
			// End:0x7FE
			if(__NFUN_176__(BlockMeleeFreq, TestBlockMeleeFreq))
			{
				BlockMeleeFreq = TestBlockMeleeFreq;
			}
		}
		// End:0x8C6
		if(__NFUN_130__(P2GameInfo(Level.Game).InInsanemode(), __NFUN_129__(bPlayer)))
		{
			// End:0x84E
			if(__NFUN_178__(__NFUN_195__(), 0.1000000))
			{
				CreateInventoryForDifficulty(RandomRareWeapons[__NFUN_167__(RandomRareWeapons.Length)]);				
			}
			else
			{
				CreateInventoryForDifficulty(RandomInsaneWeapons[__NFUN_167__(RandomInsaneWeapons.Length)]);
			}
			// End:0x87C
			if(__NFUN_176__(PainThreshold, 1.0000000))
			{
				PainThreshold = 1.0000000;
			}
			// End:0x896
			if(__NFUN_176__(Cajones, 1.0000000))
			{
				Cajones = 1.0000000;
			}
			TestBlockMeleeFreq = RandRange(0.5000000, 1.0000000);
			// End:0x8C6
			if(__NFUN_176__(BlockMeleeFreq, TestBlockMeleeFreq))
			{
				BlockMeleeFreq = TestBlockMeleeFreq;
			}
		}
		// End:0x9EE
		if(__NFUN_130__(P2GameInfo(Level.Game).InLudicrousMode(), __NFUN_129__(bPlayer)))
		{
			// End:0x916
			if(__NFUN_178__(__NFUN_195__(), 0.0800000))
			{
				CreateInventoryForDifficulty(RandomLudicrousWeaponsSuperRare[__NFUN_167__(RandomLudicrousWeaponsSuperRare.Length)]);				
			}
			else
			{
				// End:0x939
				if(__NFUN_178__(__NFUN_195__(), 0.2500000))
				{
					CreateInventoryForDifficulty(RandomLudicrousWeaponsRare[__NFUN_167__(RandomLudicrousWeaponsRare.Length)]);					
				}
				else
				{
					CreateInventoryForDifficulty(RandomLudicrousWeapons[__NFUN_167__(RandomLudicrousWeapons.Length)]);
				}
			}
			// End:0x967
			if(__NFUN_176__(PainThreshold, 1.0000000))
			{
				PainThreshold = 1.0000000;
			}
			// End:0x981
			if(__NFUN_176__(Cajones, 1.0000000))
			{
				Cajones = 1.0000000;
			}
			TestBlockMeleeFreq = RandRange(0.7500000, 1.0000000);
			// End:0x9B1
			if(__NFUN_176__(BlockMeleeFreq, TestBlockMeleeFreq))
			{
				BlockMeleeFreq = TestBlockMeleeFreq;
			}
			// End:0x9C5
			if(__NFUN_178__(__NFUN_195__(), 0.5000000))
			{
				bAdvancedFiring = true;
			}
			// End:0x9E6
			if(__NFUN_130__(__NFUN_129__(ClassicWeapons), __NFUN_178__(__NFUN_195__(), 0.3500000)))
			{
				bForceDualWield = true;
			}
			bRiotMode = true;
		}
		// End:0xADA
		if(P2GameInfo(Level.Game).InNukeMode())
		{
			// End:0xAA8
			if(__NFUN_129__(bPlayer))
			{
				CreateInventoryForDifficulty(RandomMassDestructionWeapons[__NFUN_167__(RandomMassDestructionWeapons.Length)]);
				// End:0xA47
				if(__NFUN_176__(PainThreshold, 1.0000000))
				{
					PainThreshold = 1.0000000;
				}
				// End:0xA61
				if(__NFUN_176__(Cajones, 1.0000000))
				{
					Cajones = 1.0000000;
				}
				TestBlockMeleeFreq = RandRange(0.2500000, 0.5000000);
				// End:0xA91
				if(__NFUN_176__(BlockMeleeFreq, TestBlockMeleeFreq))
				{
					BlockMeleeFreq = TestBlockMeleeFreq;
				}
				// End:0xAA5
				if(__NFUN_178__(__NFUN_195__(), 0.5000000))
				{
					bAdvancedFiring = true;
				}				
			}
			else
			{
				i = 0;
				J0xAAF:

				// End:0xADA [Loop If]
				if(__NFUN_150__(i, RandomMassDestructionWeapons.Length))
				{
					CreateInventoryForDifficulty(RandomMassDestructionWeapons[i]);
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0xAAF;
				}
			}
		}
		// End:0xAF0
		if(__NFUN_129__(bPlayer))
		{
			CreateInventoryByClass(UrethraClass);
		}
		thisinv = Inventory;
		J0xAFB:

		// End:0xB9C [Loop If]
		if(__NFUN_119__(thisinv, none))
		{
			// End:0xB6C
			if(__NFUN_119__(P2Weapon(thisinv), none))
			{
				// End:0xB56
				if(__NFUN_119__(UrethraWeapon(thisinv), none))
				{
					MyUrethra = Weapon(thisinv);
					MyUrethra.GiveAmmo(self);
					ClientSetUrethra(P2Weapon(thisinv));
				}
				P2Weapon(thisinv).bJustMade = false;
			}
			thisinv = thisinv.Inventory;
			__NFUN_165__(Count);
			// End:0xB99
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0xB9C;
			}
			// [Loop Continue]
			goto J0xAFB;
		}
		J0xB9C:

		// End:0xBCA
		if(__NFUN_119__(PersonController(Controller), none))
		{
			PersonController(Controller).SwitchToThisWeapon(StartWeapon_Group, StartWeapon_Offset);
		}
		// End:0xD1F
		if(__NFUN_177__(WeapChangeDist, float(0)))
		{
			// End:0xCDD
			if(__NFUN_153__(BaseEquipment.Length, 2))
			{
				// End:0xC19
				if(__NFUN_119__(BaseEquipment[int(CloseWeaponIndex)].WeaponClass, none))
				{
					CloseWeap = Class<P2Weapon>(BaseEquipment[int(CloseWeaponIndex)].WeaponClass);
				}
				// End:0xC60
				if(__NFUN_114__(CloseWeap, none))
				{
					__NFUN_231__(__NFUN_112__(string(self), " ERROR: WeapChangeDist and Close weapon is invalid!"));
				}
				// End:0xC95
				if(__NFUN_119__(BaseEquipment[int(FarWeaponIndex)].WeaponClass, none))
				{
					FarWeap = Class<P2Weapon>(BaseEquipment[int(FarWeaponIndex)].WeaponClass);
				}
				// End:0xCDA
				if(__NFUN_114__(FarWeap, none))
				{
					__NFUN_231__(__NFUN_112__(string(self), " ERROR: WeapChangeDist and Far weapon is invalid!"));
				}				
			}
			else
			{
				__NFUN_231__(__NFUN_112__(string(self), " ERROR: WeapChangeDist set with only 1 weapon!"));
				WeapChangeDist = 0.0000000;
			}
		}
		bGotDefaultInventory = true;
		// End:0xE3F
		if(__NFUN_130__(P2GameInfo(Level.Game).TheyHateMeMode(), __NFUN_129__(bPlayer)))
		{
			// End:0xE3F
			if(bHasViolentWeapon)
			{
				bPlayerIsEnemy = true;
				bPlayerIsFriend = false;
				bPlayerHater = true;
				// End:0xD8F
				if(__NFUN_176__(PainThreshold, 1.0000000))
				{
					PainThreshold = 1.0000000;
				}
				// End:0xDA9
				if(__NFUN_176__(Cajones, 1.0000000))
				{
					Cajones = 1.0000000;
				}
				// End:0xE3F
				if(__NFUN_114__(CashierController(Controller), none))
				{
					// End:0xE3F
					if(__NFUN_132__(Controller.__NFUN_303__('PoliceController'), Controller.__NFUN_303__('RWSController')))
					{
						Controller.__NFUN_279__();
						Controller = none;
						Controller = __NFUN_278__(Class'AIPack.BystanderController');
						// End:0xE3F
						if(__NFUN_119__(Controller, none))
						{
							Controller.Possess(self);
							__NFUN_184__(AIController(Controller).Skill, SkillModifier);
							CheckForAIScript();
						}
					}
				}
			}
		}
		// End:0xFCE
		if(__NFUN_130__(__NFUN_130__(P2GameInfo(Level.Game).InNightmareMode(), __NFUN_132__(P2GameInfo(Level.Game).InInsanemode(), P2GameInfo(Level.Game).InLudicrousMode())), __NFUN_129__(bPlayer)))
		{
			Gang = "PlayerHater";
			__NFUN_182__(HealthMax, 1.2500000);
			Health = int(HealthMax);
			Compassion = 0.0000000;
			WarnPeople = 0.0000000;
			Psychic = __NFUN_245__(Psychic, 0.7500000);
			WillDodge = __NFUN_245__(WillDodge, 0.7500000);
			WillKneel = __NFUN_245__(WillKneel, 0.7500000);
			WillUseCover = __NFUN_245__(WillUseCover, 0.7500000);
			Confidence = 1.0000000;
			Fitness = 1.0000000;
			Glaucoma = __NFUN_244__(Glaucoma, 0.5000000);
			TakesOnFireDamage = __NFUN_244__(TakesOnFireDamage, 0.5000000);
			TakesShotgunHeadShot = __NFUN_244__(TakesShotgunHeadShot, 0.7500000);
			TakesShovelHeadShot = __NFUN_244__(TakesShovelHeadShot, 0.7500000);
			TakesAnthraxDamage = __NFUN_244__(TakesAnthraxDamage, 0.7500000);
			TakesShockerDamage = __NFUN_244__(TakesShockerDamage, 0.7500000);
			TakesPistolHeadShot = __NFUN_244__(TakesPistolHeadShot, 0.7500000);
		}
		// End:0x1029
		if(__NFUN_130__(__NFUN_129__(bHasViolentWeapon), bInnocent))
		{
			usedam = int(__NFUN_175__(__NFUN_171__(Class'Inventory.PistolBulletAmmoInv'.default.DamageAmount, Class'BasePeople.Dude'.default.DamageMult), float(1)));
			HealthMax = float(usedam);
			Health = int(HealthMax);
		}
	}
	return;
}
