Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.PostLevelChange'
function PostLevelChange()
{
	local @NULL PlayerPawn;

	Inv = PlayerPawn.Inventory;
	J0x14:

	// End:0x498 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		oldinv = Inv.Inventory;
		// End:0xA5
		if(__NFUN_119__(PawnTravelInv(Inv), none))
		{
			i = PawnsArr.Length;
			PawnsArr.Insert(i, 1);
			PawnsArr[i] = PawnTravelInv(Inv).Info;
			PlayerPawn.DeleteInventory(Inv);
			Inv = PlayerPawn.Inventory;			
		}
		else
		{
			// End:0x117
			if(__NFUN_119__(WeaponTravelInv(Inv), none))
			{
				i = WeaponsArr.Length;
				WeaponsArr.Insert(i, 1);
				WeaponsArr[i] = WeaponTravelInv(Inv).Info;
				PlayerPawn.DeleteInventory(Inv);
				Inv = PlayerPawn.Inventory;				
			}
			else
			{
				// End:0x189
				if(__NFUN_119__(PowerupTravelInv(Inv), none))
				{
					i = PowerupsArr.Length;
					PowerupsArr.Insert(i, 1);
					PowerupsArr[i] = PowerupTravelInv(Inv).Info;
					PlayerPawn.DeleteInventory(Inv);
					Inv = PlayerPawn.Inventory;					
				}
				else
				{
					// End:0x236
					if(__NFUN_119__(PickupTravelInv(Inv), none))
					{
						ptinv = PickupTravelInv(Inv);
						j = 0;
						J0x1B0:

						// End:0x20B [Loop If]
						if(__NFUN_150__(j, ptinv.Info.Length))
						{
							i = GottenPickups.Length;
							GottenPickups.Insert(i, 1);
							GottenPickups[i] = ptinv.Info[j];
							__NFUN_165__(j);
							// [Loop Continue]
							goto J0x1B0;
						}
						PlayerPawn.DeleteInventory(Inv);
						Inv = PlayerPawn.Inventory;						
					}
					else
					{
						// End:0x2E3
						if(__NFUN_119__(DoorTravelInv(Inv), none))
						{
							dtinv = DoorTravelInv(Inv);
							j = 0;
							J0x25D:

							// End:0x2B8 [Loop If]
							if(__NFUN_150__(j, dtinv.Info.Length))
							{
								i = DoorsArr.Length;
								DoorsArr.Insert(i, 1);
								DoorsArr[i] = dtinv.Info[j];
								__NFUN_165__(j);
								// [Loop Continue]
								goto J0x25D;
							}
							PlayerPawn.DeleteInventory(Inv);
							Inv = PlayerPawn.Inventory;							
						}
						else
						{
							// End:0x390
							if(__NFUN_119__(WindowTravelInv(Inv), none))
							{
								wtinv = WindowTravelInv(Inv);
								j = 0;
								J0x30A:

								// End:0x365 [Loop If]
								if(__NFUN_150__(j, wtinv.Info.Length))
								{
									i = WindowsArr.Length;
									WindowsArr.Insert(i, 1);
									WindowsArr[i] = wtinv.Info[j];
									__NFUN_165__(j);
									// [Loop Continue]
									goto J0x30A;
								}
								PlayerPawn.DeleteInventory(Inv);
								Inv = PlayerPawn.Inventory;								
							}
							else
							{
								// End:0x481
								if(__NFUN_119__(TriggerTravelInv(Inv), none))
								{
									ttinv = TriggerTravelInv(Inv);
									j = 0;
									J0x3B7:

									// End:0x456 [Loop If]
									if(__NFUN_150__(j, ttinv.Info.Length))
									{
										i = TriggersArr.Length;
										TriggersArr.Insert(i, 1);
										TriggersArr[i] = ttinv.Info[j];
										__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "restored trigger"), TriggersArr[i].LevelName), string(TriggersArr[i].TriggerName)), 'Debug');
										__NFUN_165__(j);
										// [Loop Continue]
										goto J0x3B7;
									}
									PlayerPawn.DeleteInventory(Inv);
									Inv = PlayerPawn.Inventory;									
								}
								else
								{
									Inv = Inv.Inventory;
								}
							}
						}
					}
				}
			}
		}
		// [Loop Continue]
		goto J0x14;
	}
	Inv = PlayerPawn.Inventory;
	J0x4AC:

	// End:0x557 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x4FD
		if(__NFUN_119__(P2Weapon(Inv), none))
		{
			// End:0x4FA
			if(FoundInvHintInactive(P2Weapon(Inv).GetRank()))
			{
				P2Weapon(Inv).bAllowHints = false;
			}			
		}
		else
		{
			// End:0x540
			if(__NFUN_119__(P2PowerupInv(Inv), none))
			{
				// End:0x540
				if(FoundInvHintInactive(P2PowerupInv(Inv).GetRank()))
				{
					P2PowerupInv(Inv).bAllowHints = false;
				}
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x4AC;
	}
	// End:0x56B
	if(bFirstLevelOfDay)
	{
		RemovePersistanceForNewDay(PlayerPawn);
	}
	i = 0;
	J0x572:

	// End:0x5EA [Loop If]
	if(__NFUN_150__(i, DoorsArr.Length))
	{
		// End:0x5E0
		if(__NFUN_124__(DoorsArr[i].LevelName, LevelName))
		{
			// End:0x5DF
			foreach __NFUN_313__(Class'Postal2Game.DoorMover', D)
			{
				// End:0x5DE
				if(__NFUN_254__(D.Name, DoorsArr[i].DoorName))
				{
					D.InvisDestroy();
				}				
			}			
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x572;
	}
	i = 0;
	J0x5F1:

	// End:0x66B [Loop If]
	if(__NFUN_150__(i, WindowsArr.Length))
	{
		// End:0x661
		if(__NFUN_124__(WindowsArr[i].LevelName, LevelName))
		{
			// End:0x660
			foreach __NFUN_313__(Class'FPSGame.Prop', P)
			{
				// End:0x65F
				if(__NFUN_254__(P.Name, WindowsArr[i].WindowName))
				{
					P.Trigger(none, none);
				}				
			}			
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5F1;
	}
	i = 0;
	J0x672:

	// End:0x6EB [Loop If]
	if(__NFUN_150__(i, TriggersArr.Length))
	{
		// End:0x6E1
		if(__NFUN_124__(TriggersArr[i].LevelName, LevelName))
		{
			// End:0x6E0
			foreach __NFUN_313__(Class'Engine.Trigger', trig)
			{
				// End:0x6DF
				if(__NFUN_254__(trig.Name, TriggersArr[i].TriggerName))
				{
					trig.__NFUN_113__('Disabled');
				}				
			}			
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x672;
	}
	i = 0;
	J0x6F2:

	// End:0x77D [Loop If]
	if(__NFUN_150__(i, PawnsArr.Length))
	{
		// End:0x773
		if(__NFUN_124__(PawnsArr[i].LevelName, LevelName))
		{
			// End:0x772
			foreach __NFUN_313__(Class'FPSGame.FPSPawn', fpawn, PawnsArr[i].Tag)
			{
				// End:0x765
				if(__NFUN_119__(fpawn.Controller, none))
				{
					fpawn.Controller.__NFUN_279__();
				}
				fpawn.__NFUN_279__();				
			}			
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x6F2;
	}
	i = __NFUN_147__(WeaponsArr.Length, 1);
	J0x78C:

	// End:0x7EF [Loop If]
	if(__NFUN_153__(i, 0))
	{
		// End:0x7E5
		if(__NFUN_124__(WeaponsArr[i].LevelName, LevelName))
		{
			Class'Postal2Game.P2WeaponPickup'.static.PersistentRestore(WeaponsArr[i], PlayerPawn.Level);
			WeaponsArr.Remove(i, 1);
		}
		__NFUN_166__(i);
		// [Loop Continue]
		goto J0x78C;
	}
	i = __NFUN_147__(PowerupsArr.Length, 1);
	J0x7FE:

	// End:0x861 [Loop If]
	if(__NFUN_153__(i, 0))
	{
		// End:0x857
		if(__NFUN_124__(PowerupsArr[i].LevelName, LevelName))
		{
			Class'Postal2Game.P2PowerupPickup'.static.PersistentRestore(PowerupsArr[i], PlayerPawn.Level);
			PowerupsArr.Remove(i, 1);
		}
		__NFUN_166__(i);
		// [Loop Continue]
		goto J0x7FE;
	}
	i = 0;
	J0x868:

	// End:0x8D5 [Loop If]
	if(__NFUN_150__(i, CurrentHaters.Length))
	{
		// End:0x8CA
		foreach __NFUN_313__(Class'Postal2Game.P2Pawn', ppawn)
		{
			// End:0x8C9
			if(ppawn.__NFUN_303__(CurrentHaters[i].ClassName))
			{
				ppawn.bPlayerIsEnemy = true;
				ppawn.bPlayerHater = true;
			}			
		}		
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x868;
	}
	SetRadioTimer();
	p2p = P2Player(PlayerPawn.Controller);
	// End:0xAB1
	if(__NFUN_119__(p2p, none))
	{
		p2p.LastWeaponGroupPee = LastWeaponGroupPee;
		p2p.LastWeaponOffsetPee = LastWeaponOffsetPee;
		p2p.LastWeaponGroupHands = LastWeaponGroupHands;
		p2p.LastWeaponOffsetHands = LastWeaponOffsetHands;
		// End:0x998
		if(__NFUN_130__(__NFUN_129__(bPreGameMode), __NFUN_129__(bFirstLevelOfDay)))
		{
			p2p.CurrentClothes = CurrentClothes;
			p2p.SetClothes(p2p.CurrentClothes);
		}
		p2p.TimeSinceErrandCheck = TimeSinceErrandCheck;
		p2p.MapReminderCount = MapReminderCount;
		// End:0x9DA
		if(bCheatGod)
		{
			p2p.bGodMode = true;
		}
		// End:0xA2E
		if(bCharisma)
		{
			// End:0xA2D
			foreach __NFUN_313__(Class'Postal2Game.P2Pawn', ppawn)
			{
				// End:0xA2C
				if(__NFUN_129__(ppawn.bPlayerIsEnemy))
				{
					ppawn.bPlayerIsFriend = true;
					ppawn.FriendDamageThreshold = 1000.0000000;
				}				
			}			
		}
		p2p.SetupCatnipUseage(CatnipUseTime);
		p2p.SetupDualWielding(DualWieldUseTime);
		p2p.HudArmorClass = HudArmorClass;
		// End:0xAB1
		if(__NFUN_119__(HudArmorClass, none))
		{
			Inv = __NFUN_278__(HudArmorClass);
			p2p.HudArmorIcon = Texture(Inv.Icon);
			Inv.__NFUN_279__();
		}
	}
	return;
}
