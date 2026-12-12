Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.SliderChanged'
function SliderChanged()
{
	local int bindingNo;

	SetValue(aBindings[bindingNo]);
	// End:0x93
	if(__NFUN_154__(bindingNo, 0))
	{
		i = int(__NFUN_175__(float(11), MoveSenseSlider.GetValue()));
		f = __NFUN_172__(float(i), 5.0000000);
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SET", "Postal2Game.P2Player JoySensitivity"), string(f)));
	}
	return;
}
