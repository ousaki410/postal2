Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.FluidSliderChanged'
function FluidSliderChanged()
{
	// End:0x80
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo FluidDetail"), string(FluidSlider.GetValue())));
		// End:0x80
		if(__NFUN_180__(FluidSlider.GetValue(), float(11)))
		{
			ShowWarning(FluidSliderWarningTitle, FluidSliderWarningText);
		}
	}
	return;
}
