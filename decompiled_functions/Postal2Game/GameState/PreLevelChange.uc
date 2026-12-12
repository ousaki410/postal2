Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.PreLevelChange'
function PreLevelChange()
{
	local @NULL PlayerPawn;

	// End:0x3C
	if(P2GameInfo(Level.Game).GetPlayer().DebugEnabled())
	{
		PlayerCheated("Debug Menu");
	}
	// End:0x68
	if(__NFUN_124__(__NFUN_234__(LevelName, 4), ".fuk"))
	{
		LevelName = __NFUN_128__(LevelName, __NFUN_147__(__NFUN_125__(LevelName), 4));
	}
	// End:0x7C
	if(bSendingPlayerToJail)
	{
		bPlayerInCell = true;		
	}
	else
	{
		bPlayerInCell = false;
	}
	p2p = P2Player(PlayerPawn.Controller);
	// End:0x208
	if(__NFUN_119__(p2p, none))
	{
		LastWeaponGroupPee = p2p.LastWeaponGroupPee;
		LastWeaponOffsetPee = p2p.LastWeaponOffsetPee;
		LastWeaponGroupHands = p2p.LastWeaponGroupHands;
		LastWeaponOffsetHands = p2p.LastWeaponOffsetHands;
		// End:0x14D
		if(__NFUN_119__(PlayerPawn.SelectedItem, none))
		{
			LastSelectedInventoryGroup = int(PlayerPawn.SelectedItem.InventoryGroup);
			LastSelectedInventoryOffset = int(PlayerPawn.SelectedItem.GroupOffset);			
		}
		else
		{
			LastSelectedInventoryGroup = -1;
		}
		// End:0x17A
		if(__NFUN_129__(bPlayerInCell))
		{
			CurrentClothes = p2p.CurrentClothes;			
		}
		else
		{
			CurrentClothes = p2p.DefaultClothes;
		}
		TimeSinceErrandCheck = p2p.TimeSinceErrandCheck;
		MapReminderCount = p2p.MapReminderCount;
		bCheatGod = p2p.bGodMode;
		CatnipUseTime = p2p.CatnipUseTime;
		DualWieldUseTime = p2p.DualWieldUseTime;
		HudArmorClass = p2p.HudArmorClass;
	}
	// End:0x251
	foreach __NFUN_313__(Class'Postal2Game.DoorMover', D)
	{
		// End:0x250
		if(__NFUN_130__(__NFUN_178__(D.Health, float(0)), __NFUN_242__(D.bHidden, true)))
		{
			AddPersistentDoor(D);
		}		
	}	
	// End:0x282
	foreach __NFUN_313__(Class'FPSGame.Prop', Wind)
	{
		// End:0x281
		if(Wind.__NFUN_281__('Broken'))
		{
			AddPersistentWindow(Wind);
		}		
	}	
	// End:0x2B1
	foreach __NFUN_313__(Class'Postal2Game.ATMTrigger', trig)
	{
		// End:0x2B0
		if(trig.bTriggered)
		{
			AddPersistentTrigger(trig);
		}		
	}	
	// End:0x389
	foreach __NFUN_313__(Class'FPSGame.FPSPawn', P)
	{
		// End:0x388
		if(__NFUN_130__(__NFUN_130__(P.bPersistent, __NFUN_152__(P.Health, 0)), __NFUN_255__(P.Tag, 'None')))
		{
			i = PawnsArr.Length;
			PawnsArr.Insert(i, 1);
			// End:0x353
			if(__NFUN_123__(P.OrigLevelName, ""))
			{
				PawnsArr[i].LevelName = P.OrigLevelName;				
			}
			else
			{
				PawnsArr[i].LevelName = LevelName;
			}
			PawnsArr[i].Tag = P.Tag;
		}		
	}	
	// End:0x3F5
	foreach __NFUN_313__(Class'Postal2Game.P2WeaponPickup', wp)
	{
		// End:0x3F4
		if(wp.bPersistent)
		{
			i = WeaponsArr.Length;
			WeaponsArr.Insert(i, 1);
			WeaponsArr[i].LevelName = LevelName;
			wp.PersistentSave(WeaponsArr[i]);
		}		
	}	
	// End:0x461
	foreach __NFUN_313__(Class'Postal2Game.P2PowerupPickup', pp)
	{
		// End:0x460
		if(pp.bPersistent)
		{
			i = PowerupsArr.Length;
			PowerupsArr.Insert(i, 1);
			PowerupsArr[i].LevelName = LevelName;
			pp.PersistentSave(PowerupsArr[i]);
		}		
	}	
	// End:0x8F8
	if(__NFUN_129__(bChangeDayPostTravel))
	{
		i = 0;
		J0x474:

		// End:0x569 [Loop If]
		if(__NFUN_150__(i, GottenPickups.Length))
		{
			// End:0x4A4
			if(__NFUN_114__(pickupinv, none))
			{
				pickupinv = __NFUN_278__(Class'Postal2Game.PickupTravelInv');
				j = 0;
			}
			// End:0x4FC
			if(__NFUN_124__(__NFUN_234__(GottenPickups[i].LevelName, 4), ".fuk"))
			{
				GottenPickups[i].LevelName = __NFUN_128__(GottenPickups[i].LevelName, __NFUN_147__(__NFUN_125__(GottenPickups[i].LevelName), 4));
			}
			pickupinv.Info.Insert(j, 1);
			pickupinv.Info[j] = GottenPickups[i];
			__NFUN_165__(j);
			// End:0x55F
			if(__NFUN_154__(j, 25))
			{
				PlayerPawn.AddInventory(pickupinv);
				pickupinv = none;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x474;
		}
		// End:0x58F
		if(__NFUN_119__(pickupinv, none))
		{
			PlayerPawn.AddInventory(pickupinv);
			pickupinv = none;
		}
		i = 0;
		J0x596:

		// End:0x68B [Loop If]
		if(__NFUN_150__(i, DoorsArr.Length))
		{
			// End:0x5C6
			if(__NFUN_114__(doorinv, none))
			{
				doorinv = __NFUN_278__(Class'Postal2Game.DoorTravelInv');
				j = 0;
			}
			// End:0x61E
			if(__NFUN_124__(__NFUN_234__(DoorsArr[i].LevelName, 4), ".fuk"))
			{
				DoorsArr[i].LevelName = __NFUN_128__(DoorsArr[i].LevelName, __NFUN_147__(__NFUN_125__(DoorsArr[i].LevelName), 4));
			}
			doorinv.Info.Insert(j, 1);
			doorinv.Info[j] = DoorsArr[i];
			__NFUN_165__(j);
			// End:0x681
			if(__NFUN_154__(j, 25))
			{
				PlayerPawn.AddInventory(doorinv);
				doorinv = none;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x596;
		}
		// End:0x6B1
		if(__NFUN_119__(doorinv, none))
		{
			PlayerPawn.AddInventory(doorinv);
			doorinv = none;
		}
		i = 0;
		J0x6B8:

		// End:0x7AD [Loop If]
		if(__NFUN_150__(i, WindowsArr.Length))
		{
			// End:0x6E8
			if(__NFUN_114__(windowinv, none))
			{
				windowinv = __NFUN_278__(Class'Postal2Game.WindowTravelInv');
				j = 0;
			}
			// End:0x740
			if(__NFUN_124__(__NFUN_234__(WindowsArr[i].LevelName, 4), ".fuk"))
			{
				WindowsArr[i].LevelName = __NFUN_128__(WindowsArr[i].LevelName, __NFUN_147__(__NFUN_125__(WindowsArr[i].LevelName), 4));
			}
			windowinv.Info.Insert(j, 1);
			windowinv.Info[j] = WindowsArr[i];
			__NFUN_165__(j);
			// End:0x7A3
			if(__NFUN_154__(j, 25))
			{
				PlayerPawn.AddInventory(windowinv);
				windowinv = none;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x6B8;
		}
		// End:0x7D3
		if(__NFUN_119__(windowinv, none))
		{
			PlayerPawn.AddInventory(windowinv);
			windowinv = none;
		}
		i = 0;
		J0x7DA:

		// End:0x8CF [Loop If]
		if(__NFUN_150__(i, TriggersArr.Length))
		{
			// End:0x80A
			if(__NFUN_114__(triggerinv, none))
			{
				triggerinv = __NFUN_278__(Class'Postal2Game.TriggerTravelInv');
				j = 0;
			}
			// End:0x862
			if(__NFUN_124__(__NFUN_234__(TriggersArr[i].LevelName, 4), ".fuk"))
			{
				TriggersArr[i].LevelName = __NFUN_128__(TriggersArr[i].LevelName, __NFUN_147__(__NFUN_125__(TriggersArr[i].LevelName), 4));
			}
			triggerinv.Info.Insert(j, 1);
			triggerinv.Info[j] = TriggersArr[i];
			__NFUN_165__(j);
			// End:0x8C5
			if(__NFUN_154__(j, 25))
			{
				PlayerPawn.AddInventory(triggerinv);
				triggerinv = none;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x7DA;
		}
		// End:0x8F5
		if(__NFUN_119__(triggerinv, none))
		{
			PlayerPawn.AddInventory(triggerinv);
			triggerinv = none;
		}		
	}
	else
	{
		RemovePersistanceForNewDay(PlayerPawn);
	}
	i = 0;
	J0x90A:

	// End:0x960 [Loop If]
	if(__NFUN_150__(i, PawnsArr.Length))
	{
		pawninv = __NFUN_278__(Class'Postal2Game.PawnTravelInv');
		pawninv.Info = PawnsArr[i];
		PlayerPawn.AddInventory(pawninv);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x90A;
	}
	i = 0;
	J0x967:

	// End:0x9BD [Loop If]
	if(__NFUN_150__(i, WeaponsArr.Length))
	{
		weaponinv = __NFUN_278__(Class'Postal2Game.WeaponTravelInv');
		weaponinv.Info = WeaponsArr[i];
		PlayerPawn.AddInventory(weaponinv);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x967;
	}
	i = 0;
	J0x9C4:

	// End:0xA1A [Loop If]
	if(__NFUN_150__(i, PowerupsArr.Length))
	{
		powerupinv = __NFUN_278__(Class'Postal2Game.PowerupTravelInv');
		powerupinv.Info = PowerupsArr[i];
		PlayerPawn.AddInventory(powerupinv);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x9C4;
	}
	P2GameInfo(Level.Game).GameDifficulty = float(GameDifficulty);
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo GameDifficulty"), string(P2GameInfo(Level.Game).GameDifficulty)));
	return;
}
