Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ConvertToNewGameState'
function ConvertToNewGameState()
{
	local @NULL OldGS;

	// End:0x21
	if(OldGS.DidPlayerCheat())
	{
		TheGameState.PlayerCheated();
	}
	TheGameState.PeopleKilled = OldGS.PeopleKilled;
	TheGameState.ZombiesKilledOverall = OldGS.ZombiesKilledOverall;
	TheGameState.HeadsLopped = OldGS.HeadsLopped;
	TheGameState.LimbsHacked = OldGS.LimbsHacked;
	TheGameState.ZombiesResurrected = OldGS.ZombiesResurrected;
	TheGameState.CopsKilled = OldGS.CopsKilled;
	TheGameState.ElephantsKilled = OldGS.ElephantsKilled;
	TheGameState.DogsKilled = OldGS.DogsKilled;
	TheGameState.CatsKilled = OldGS.CatsKilled;
	TheGameState.PistolHeadShot = OldGS.PistolHeadShot;
	TheGameState.ShotgunHeadShot = OldGS.ShotgunHeadShot;
	TheGameState.RifleHeadShot = OldGS.RifleHeadShot;
	TheGameState.CatsUsed = OldGS.CatsUsed;
	TheGameState.MoneySpent = OldGS.MoneySpent;
	TheGameState.PeeTotal = OldGS.PeeTotal;
	TheGameState.DoorsKicked = OldGS.DoorsKicked;
	TheGameState.TimesArrested = OldGS.TimesArrested;
	TheGameState.DressedAsCop = OldGS.DressedAsCop;
	TheGameState.DogsTrained = OldGS.DogsTrained;
	TheGameState.PeopleRoasted = OldGS.PeopleRoasted;
	TheGameState.CopsLuredByDonuts = OldGS.CopsLuredByDonuts;
	TheGameState.BaseballHeads = OldGS.BaseballHeads;
	TheGameState.bAddedNewHaters = OldGS.bAddedNewHaters;
	TheGameState.CurrentDay = OldGS.CurrentDay;
	TheGameState.bChangeDayPostTravel = OldGS.bChangeDayPostTravel;
	TheGameState.bChangeDayForDebug = OldGS.bChangeDayForDebug;
	TheGameState.NextDay = OldGS.NextDay;
	TheGameState.ErrandsCompletedToday = OldGS.ErrandsCompletedToday;
	TheGameState.bFirstLevelOfGame = OldGS.bFirstLevelOfGame;
	TheGameState.bFirstLevelOfDay = OldGS.bFirstLevelOfDay;
	TheGameState.JailCellNumber = OldGS.JailCellNumber;
	TheGameState.LastJailCellNumber = OldGS.LastJailCellNumber;
	TheGameState.bLastLevelExitWasReal = OldGS.bLastLevelExitWasReal;
	TheGameState.bShowGameInfo = OldGS.bShowGameInfo;
	TheGameState.CopRadioTime = OldGS.CopRadioTime;
	TheGameState.bPlayerInCell = OldGS.bPlayerInCell;
	TheGameState.bTakePlayerInventory = OldGS.bTakePlayerInventory;
	TheGameState.bNiceDude = OldGS.bNiceDude;
	TheGameState.LastWeaponGroupPee = OldGS.LastWeaponGroupPee;
	TheGameState.LastWeaponOffsetPee = OldGS.LastWeaponOffsetPee;
	TheGameState.LastWeaponGroupHands = OldGS.LastWeaponGroupHands;
	TheGameState.LastWeaponOffsetHands = OldGS.LastWeaponOffsetHands;
	TheGameState.LastSelectedInventoryGroup = OldGS.LastSelectedInventoryGroup;
	TheGameState.LastSelectedInventoryOffset = OldGS.LastSelectedInventoryOffset;
	TheGameState.CatnipUseTime = OldGS.CatnipUseTime;
	TheGameState.HudArmorClass = OldGS.HudArmorClass;
	TheGameState.bCheatGod = OldGS.bCheatGod;
	TheGameState.bEGameStart = OldGS.bEGameStart;
	TheGameState.bPreGameMode = OldGS.bPreGameMode;
	TheGameState.CurrentClothes = OldGS.CurrentClothes;
	TheGameState.TimeSinceErrandCheck = OldGS.TimeSinceErrandCheck;
	TheGameState.MapReminderCount = OldGS.MapReminderCount;
	TheGameState.bIsApocalypse = OldGS.bIsApocalypse;
	TheGameState.MostRecentGameSlot = OldGS.MostRecentGameSlot;
	TheGameState.DemoTime = OldGS.DemoTime;
	TheGameState.bGetsHeadShots = OldGS.bGetsHeadShots;
	TheGameState.GameDifficulty = OldGS.GameDifficulty;
	TheGameState.bLieberMode = OldGS.bLieberMode;
	TheGameState.bHestonMode = OldGS.bHestonMode;
	TheGameState.bTheyHateMeMode = OldGS.bTheyHateMeMode;
	TheGameState.bInsaneoMode = OldGS.bInsaneoMode;
	TheGameState.bExpertMode = OldGS.bExpertMode;
	TheGameState.bMasochistMode = OldGS.bMasochistMode;
	TheGameState.bVeteranMode = OldGS.bVeteranMode;
	TheGameState.bMeeleMode = OldGS.bMeeleMode;
	TheGameState.bHardLieberMode = OldGS.bHardLieberMode;
	TheGameState.bNukeMode = OldGS.bNukeMode;
	TheGameState.TimeElapsed = OldGS.TimeElapsed;
	TheGameState.bShovelEndingDQ = OldGS.bShovelEndingDQ;
	TheGameState.bReadMondayPaper = OldGS.bReadMondayPaper;
	TheGameState.bReadTuesdayPaper = OldGS.bReadTuesdayPaper;
	TheGameState.bReadWednesdayPaper = OldGS.bReadWednesdayPaper;
	TheGameState.bReadThursdayPaper = OldGS.bReadThursdayPaper;
	TheGameState.bReadFridayPaper = OldGS.bReadFridayPaper;
	TheGameState.DressedAsGimp = OldGS.DressedAsGimp;
	TheGameState.CrackSmoked = OldGS.CrackSmoked;
	TheGameState.CatnipSmoked = OldGS.CatnipSmoked;
	TheGameState.bCopKilla = OldGS.bCopKilla;
	TheGameState.bCharisma = OldGS.bCharisma;
	TheGameState.RandSeed = OldGS.RandSeed;
	i = 0;
	J0x97A:

	// End:0x9C6 [Loop If]
	if(__NFUN_150__(i, OldGS.DoorsArr.Length))
	{
		TheGameState.DoorsArr[i] = OldGS.DoorsArr[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x97A;
	}
	i = 0;
	J0x9CD:

	// End:0xA19 [Loop If]
	if(__NFUN_150__(i, OldGS.PawnsArr.Length))
	{
		TheGameState.PawnsArr[i] = OldGS.PawnsArr[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x9CD;
	}
	i = 0;
	J0xA20:

	// End:0xA6C [Loop If]
	if(__NFUN_150__(i, OldGS.WeaponsArr.Length))
	{
		TheGameState.WeaponsArr[i] = OldGS.WeaponsArr[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA20;
	}
	i = 0;
	J0xA73:

	// End:0xABF [Loop If]
	if(__NFUN_150__(i, OldGS.PowerupsArr.Length))
	{
		TheGameState.PowerupsArr[i] = OldGS.PowerupsArr[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xA73;
	}
	i = 0;
	J0xAC6:

	// End:0xB12 [Loop If]
	if(__NFUN_150__(i, OldGS.TeleportedPawns.Length))
	{
		TheGameState.TeleportedPawns[i] = OldGS.TeleportedPawns[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xAC6;
	}
	i = 0;
	J0xB19:

	// End:0xB65 [Loop If]
	if(__NFUN_150__(i, OldGS.CompletedErrands.Length))
	{
		TheGameState.CompletedErrands[i] = OldGS.CompletedErrands[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB19;
	}
	i = 0;
	J0xB6C:

	// End:0xBB8 [Loop If]
	if(__NFUN_150__(i, OldGS.ActivatedErrands.Length))
	{
		TheGameState.ActivatedErrands[i] = OldGS.ActivatedErrands[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB6C;
	}
	i = 0;
	J0xBBF:

	// End:0xC0B [Loop If]
	if(__NFUN_150__(i, OldGS.RevealedErrands.Length))
	{
		TheGameState.RevealedErrands[i] = OldGS.RevealedErrands[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xBBF;
	}
	i = 0;
	J0xC12:

	// End:0xC5E [Loop If]
	if(__NFUN_150__(i, OldGS.CurrentHaters.Length))
	{
		TheGameState.CurrentHaters[i] = OldGS.CurrentHaters[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xC12;
	}
	i = 0;
	J0xC65:

	// End:0xCB1 [Loop If]
	if(__NFUN_150__(i, OldGS.GottenPickups.Length))
	{
		TheGameState.GottenPickups[i] = OldGS.GottenPickups[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xC65;
	}
	i = 0;
	J0xCB8:

	// End:0xD04 [Loop If]
	if(__NFUN_150__(i, OldGS.InactiveInvHints.Length))
	{
		TheGameState.InactiveInvHints[i] = OldGS.InactiveInvHints[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xCB8;
	}
	return;
}
