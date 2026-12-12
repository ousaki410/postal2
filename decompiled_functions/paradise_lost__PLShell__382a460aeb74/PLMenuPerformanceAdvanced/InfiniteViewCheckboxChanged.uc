Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuPerformanceAdvanced.InfiniteViewCheckboxChanged'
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
