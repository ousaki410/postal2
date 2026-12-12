Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageClassic.LoadValues'
function LoadValues()
{
	local float fVal;

	// End:0x2C
	if(__NFUN_114__(GameRadioGroup.GetSelectedButton(), ClassicGameRadio))
	{
		LastRadio = 0;
		RGStr = "";		
	}
	else
	{
		LastRadio = 1;
		RGStr = "RG";
	}
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicLoadScreens")));
	ClassicLoadCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicHands")));
	ClassicHandsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicAnimations"), RGStr)));
	ClassicAnimsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicHUDIcons"), RGStr)));
	ClassicIconsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicZombies"), RGStr)));
	ClassicZombiesCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicCars"), RGStr)));
	ClassicCarsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicDude"), RGStr)));
	ClassicDudeCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicMelee"), RGStr)));
	MeleeBloodCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bNoAWWeapons"), RGStr)));
	NoAWWeaponsCheckbox.SetValue(__NFUN_129__(flag));
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_168__("get", "Postal2Game.xPatchManager bAllowExceptions"), RGStr)));
	AllowExceptionsCheckbox.SetValue(flag);
	flag = GetGameSingle().InClassicMode();
	ClassicModeCheckbox.SetValue(flag);
	// End:0x4E0
	if(__NFUN_114__(GameRadioGroup.GetSelectedButton(), ClassicGameRadio))
	{
		ClassicLoadCheckbox.bDisabled = true;
		ClassicLoadCheckbox.bChecked = true;
		ClassicHandsCheckbox.ShowWindow();
		AllowExceptionsCheckbox.ShowWindow();
		NoAWWeaponsCheckbox.ShowWindow();
		// End:0x4E0
		if(AllowExceptionsCheckbox.GetValue())
		{
			ShowExceptions();
		}
	}
	// End:0x595
	if(__NFUN_114__(GameRadioGroup.GetSelectedButton(), RegularGameRadio))
	{
		ClassicLoadCheckbox.bDisabled = false;
		ClassicLoadCheckbox.bChecked = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicLoadScreens")));
		ClassicHandsCheckbox.HideWindow();
		AllowExceptionsCheckbox.HideWindow();
		NoAWWeaponsCheckbox.HideWindow();
		HideExceptions();
	}
	return;
}
