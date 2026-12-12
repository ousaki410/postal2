Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPerformanceAdvanced.BoltonCheckBoxChanged'
function BoltonCheckBoxChanged()
{
	// End:0x71
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "GameTypes.ChameleonPlus bUseExtendedBoltons"), string(BoltonCheckbox.bChecked)));
		ShowWarning(BoltonChangedWarningTitle, BoltonChangedWarningText);
	}
	return;
}
