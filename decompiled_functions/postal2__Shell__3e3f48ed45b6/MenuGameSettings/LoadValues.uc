Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameSettings.LoadValues'
function LoadValues()
{
	local float val;

	bUpdate = false;
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfoSingle bDrawTime")));
	DrawTimeCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfoSingle bStrictTime")));
	StrictTimeCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "GameTypes.P2AchievementManager bDisplayAchievements")));
	AchCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfoSingle bUseAutoSave")));
	AutoSaveCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player ShowBlood")));
	GoreCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bInventoryHints")));
	InvHintsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bGameplayHints")));
	GameHintsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2PLayer bMPHints")));
	MpHintsCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2PLayer bWeaponBob")));
	WeaponBobCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController bneverswitchonpickup")));
	WeaponSwitchCheckbox.SetValue(__NFUN_129__(flag));
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController bNeverSwitchItemOnPickup")));
	ItemSwitchCheckbox.SetValue(__NFUN_129__(flag));
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bAutoSwitchOnEmpty")));
	WeaponEmptyCheckbox.SetValue(flag);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player HurtBarAlpha")));
	DamageFlashSlider.SetValue(val);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bShowTracers")));
	TracersCheckbox.SetValue(flag);
	val = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.GameInfo AutoAim")));
	AutoAimSlider.SetValue(__NFUN_171__(__NFUN_175__(1.0000000, val), 100.0000000));
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bCrouchToggle")));
	CrouchToggleCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2Player bDualWieldSwap")));
	DualWieldSwapCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bEatEffect")));
	FoodCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bCatnipEffect")));
	CatnipCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "BaseFX.EffectMaker bSTPBloodFX")));
	BloodCheckbox.SetValue(flag);
	flag = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.xPatchManager bClassicBackground")));
	ClassicBackgroundCheckbox.SetValue(flag);
	bUpdate = true;
	return;
}
