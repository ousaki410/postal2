Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchPageWeapons.GlockModeChanged'
function GlockModeChanged()
{
	local string NewGlockMode;

	// End:0x11C
	if(bInitialized)
	{
		NewGlockMode = GlockModeCombo.GetValue();
		// End:0x72
		if(__NFUN_122__(NewGlockMode, GlockModes[0]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.xPatchManager iGlockMode"), string(0)));
		}
		// End:0xC6
		if(__NFUN_122__(NewGlockMode, GlockModes[1]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.xPatchManager iGlockMode"), string(1)));
		}
		// End:0x11C
		if(__NFUN_122__(NewGlockMode, GlockModes[2]))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.xPatchManager iGlockMode"), string(2)));
		}
	}
	return;
}
