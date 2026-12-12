Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.GenEndSliderChanged'
function GenEndSliderChanged()
{
	local float fUnits;

	// End:0x1E8
	if(bUpdate)
	{
		fUnits = Meters2Units(GenEndSlider.GetValue());
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogEnd"), string(fUnits)));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogStart"), string(__NFUN_171__(fUnits, 0.1500000))));
		fUnits = __NFUN_246__(__NFUN_171__(fUnits, 2.0000000), 8000.0000000, Meters2Units(200.0000000));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogEnd"), string(fUnits)));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogStart"), string(__NFUN_171__(fUnits, 0.1500000))));
		P2GameInfo(GetPlayerOwner().Level.Game).SetZoneFogPlanes();
		P2GameInfo(GetPlayerOwner().Level.Game).SetSniperZoneFog(GetPlayerOwner());
		bUpdate = false;
		InfiniteViewCheckbox.SetValue(false);
		bUpdate = true;
	}
	return;
}
