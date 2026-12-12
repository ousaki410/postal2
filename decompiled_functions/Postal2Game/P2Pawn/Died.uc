Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.Died'
function Died()
{
	local @NULL Killer;

	// End:0x0B
	if(bDeleteMe)
	{
		return;
	}
	CheckForErrandCompleteOnDeath(Killer);
	// End:0xA0
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(Killer, none)), Killer.bIsPlayer))
	{
		P2GameInfoSingle(Level.Game).TheGameState.PawnKilledByDude(self, DamageType);
	}
	// End:0x121
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonController(Controller), none), PersonController(Controller).bRefusedToDonate), __NFUN_119__(PlayerController(Killer), none)))
	{
		// End:0x121
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Killer).GetEntryLevel().EvaluateAchievement(PlayerController(Killer), 'PetitionKill');
		}
	}
	TestClass = Class<DamageType>(DynamicLoadObject("BaseFX.FlyingSledgeDamage", Class'Core.Class'));
	// End:0x1FC
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonController(Controller), none), __NFUN_132__(__NFUN_132__(Controller.__NFUN_281__('RunToTargetFromDanger'), Controller.__NFUN_281__('RunToTargetFromAttacker')), Controller.__NFUN_281__('RunFromPisser'))), __NFUN_258__(DamageType, TestClass)))
	{
		// End:0x1FC
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Killer).GetEntryLevel().EvaluateAchievement(PlayerController(Killer), 'AngerManagement');
		}
	}
	// End:0x32C
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')))
	{
		// End:0x283
		if(__NFUN_119__(PlayerController(Killer), none))
		{
			// End:0x280
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'FireKills', 1, true);
			}			
		}
		else
		{
			// End:0x32C
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MyBodyFire, none), __NFUN_119__(MyBodyFire.Instigator, none)), __NFUN_119__(PlayerController(MyBodyFire.Instigator.Controller), none)))
			{
				// End:0x32C
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					PlayerController(MyBodyFire.Instigator.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'FireKills', 1, true);
				}
			}
		}
	}
	TestClass = Class<Inventory>(DynamicLoadObject("Inventory.GimpClothesInv", Class'Core.Class'));
	// End:0x3F2
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(Killer), none), __NFUN_258__(P2Player(Killer).CurrentClothes, TestClass)), __NFUN_129__(self.__NFUN_303__('Rednecks'))))
	{
		// End:0x3F2
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'BystandersKilledWhileGimped', 1, true);
		}
	}
	// End:0x807
	if(__NFUN_130__(__NFUN_119__(PlayerController(Killer), none), self.__NFUN_303__('PersonPawn')))
	{
		// End:0x466
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'PeopleKilled', 1, true);
		}
		// End:0x594
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "MW__"), __NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "FW__")), __NFUN_124__(GetItemName(string(Skins[0])), "Gimp")), __NFUN_124__(GetItemName(string(Skins[0])), "Priest")), __NFUN_124__(GetItemName(string(Skins[0])), "RWS_Pants")), __NFUN_124__(GetItemName(string(Skins[0])), "RWS_Shorts")), __NFUN_124__(GetItemName(string(Skins[0])), "UncleDave")))
		{
			// End:0x594
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'WhitesKilled', 1, true);
			}
		}
		// End:0x624
		if(__NFUN_132__(__NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "MM__"), __NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "FM__")))
		{
			// End:0x624
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'MexicansKilled', 1, true);
			}
		}
		// End:0x6F5
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "MB__"), __NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "FB__")), __NFUN_124__(GetItemName(string(Skins[0])), "Colemans_Crew")), __NFUN_124__(GetItemName(string(Skins[0])), "Gary")))
		{
			// End:0x6F5
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'BlacksKilled', 1, true);
			}
		}
		// End:0x7C1
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "MF__"), __NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "FF__")), __NFUN_124__(GetItemName(string(Skins[0])), "Habib")), __NFUN_124__(GetItemName(string(Skins[0])), "Kumquat")))
		{
			// End:0x7C1
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Killer).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Killer), 'FanaticsKilled', 1, true);
			}
		}
		// End:0x807
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Killer).GetEntryLevel().EvaluateAchievement(PlayerController(Killer), 'EqualOpportunityKiller');
		}
	}
	// End:0x842
	if(Level.Game.PreventDeath(self, Killer, DamageType, HitLocation))
	{
		Health = __NFUN_250__(Health, 1);
		return;
	}
	Health = __NFUN_249__(0, Health);
	Level.Game.Killed(Killer, Controller, self, DamageType);
	// End:0x8A0
	if(__NFUN_119__(Killer, none))
	{
		TriggerEvent(Event, self, Killer.Pawn);		
	}
	else
	{
		TriggerEvent(Event, self, none);
	}
	__NFUN_182__(Velocity.Z, 1.3000000);
	// End:0x8DB
	if(IsHumanControlled())
	{
		PlayerController(Controller).ForceDeathUpdate();
	}
	PlayDying(DamageType, HitLocation);
	// End:0x908
	if(Level.Game.bGameEnded)
	{
		return;
	}
	// End:0x930
	if(__NFUN_130__(__NFUN_129__(bPhysicsAnimUpdate), __NFUN_129__(IsLocallyControlled())))
	{
		ClientDying(DamageType, HitLocation);
	}
	return;
}
