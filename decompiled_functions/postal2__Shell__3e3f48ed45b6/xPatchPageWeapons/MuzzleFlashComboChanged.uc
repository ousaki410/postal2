Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageWeapons.MuzzleFlashComboChanged'
function MuzzleFlashComboChanged()
{
	local string NewMuzzleFlashMode;

	// End:0xDF
	if(bInitialized)
	{
		NewMuzzleFlashMode = MuzzleFlashCombo.GetValue();
		// End:0x71
		if(__NFUN_122__(NewMuzzleFlashMode, MuzzleFlashModes[0]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.xPatchManager iMFEffect"), string(0)));
		}
		// End:0xC4
		if(__NFUN_122__(NewMuzzleFlashMode, MuzzleFlashModes[1]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.xPatchManager iMFEffect"), string(1)));
		}
		Class'Postal2Game.P2Weapon'.static.ViewmodelSettingsUpdated(P2Player(GetPlayerOwner()), false);
	}
	return;
}
