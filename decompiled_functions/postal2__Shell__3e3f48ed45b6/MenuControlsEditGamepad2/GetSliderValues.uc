Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEditGamepad2.GetSliderValues'
function GetSliderValues()
{
	local string Binding;

	SpeedBase = 4.0000000;
	DeadZone = 0.2000000;
	Invert = 1;
	Args = Split(Binding, " ");
	i = 0;
	J0x38:

	// End:0x126 [Loop If]
	if(__NFUN_150__(i, Args.Length))
	{
		// End:0x90
		if(__NFUN_122__(__NFUN_235__(__NFUN_128__(Args[i], 10)), "SPEEDBASE="))
		{
			SpeedBase = float(__NFUN_234__(Args[i], __NFUN_147__(__NFUN_125__(Args[i]), 10)));
		}
		// End:0xD7
		if(__NFUN_122__(__NFUN_235__(__NFUN_128__(Args[i], 9)), "DEADZONE="))
		{
			DeadZone = float(__NFUN_234__(Args[i], __NFUN_147__(__NFUN_125__(Args[i]), 9)));
		}
		// End:0x11C
		if(__NFUN_122__(__NFUN_235__(__NFUN_128__(Args[i], 7)), "INVERT="))
		{
			Invert = int(__NFUN_234__(Args[i], __NFUN_147__(__NFUN_125__(Args[i]), 7)));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x38;
	}
	return;
}
