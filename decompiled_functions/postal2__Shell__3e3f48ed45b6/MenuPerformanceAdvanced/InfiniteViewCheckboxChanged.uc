Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.InfiniteViewCheckboxChanged'
function InfiniteViewCheckboxChanged()
{
	// End:0x1C0
	if(bUpdate)
	{
		// End:0x1A0
		if(InfiniteViewCheckbox.bChecked)
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogEnd"), string(50000.0000000)));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GeneralFogStart"), string(50000.0000000)));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogEnd"), string(50000.0000000)));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo SniperFogStart"), string(50000.0000000)));
			ShowWarning(PerformanceWarningTitle, PerformanceWarningText);
			P2GameInfo(GetPlayerOwner().Level.Game).SetZoneFogPlanes();
			P2GameInfo(GetPlayerOwner().Level.Game).SetSniperZoneFog(GetPlayerOwner());			
		}
		else
		{
			GenEndSlider.SetValue(Units2Meters(8000.0000000));
			GenEndSliderChanged();
		}
	}
	return;
}
