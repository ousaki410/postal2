Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.ResponsivenessSliderChanged'
function ResponsivenessSliderChanged()
{
	local float ResponsivenessX;

	// End:0xDF
	if(bUpdate)
	{
		ResponsivenessX = __NFUN_174__(1.0000000, __NFUN_172__(ResponsivenessSliderX.GetValue(), 10.0000000));
		ResponsivenessY = __NFUN_174__(1.0000000, __NFUN_172__(ResponsivenessSliderY.GetValue(), 10.0000000));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SET", "Postal2Game.P2Player LookSensitivityX"), string(ResponsivenessX)));
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SET", "Postal2Game.P2Player LookSensitivityY"), string(ResponsivenessY)));
	}
	return;
}
