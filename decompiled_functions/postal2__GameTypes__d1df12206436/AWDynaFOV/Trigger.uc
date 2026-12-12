Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDynaFOV.Trigger'
function Trigger()
{
	local @NULL Other;

	P = Level.ControllerList;
	J0x14:

	// End:0x5D [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0x46
		if(P.__NFUN_303__('PlayerController'))
		{
			MyPC = PlayerController(P);
			// [Explicit Break]
			goto J0x5D;
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	J0x5D:

	Current = CycleBase;
	MyPC.SetFOV(Current);
	// End:0xD3
	if(__NFUN_130__(__NFUN_177__(CycleTime, float(0)), __NFUN_181__(CycleRange, float(0))))
	{
		Elapsed = 0.5000000;
		direction = 1.0000000;
		__NFUN_117__('Tick');
		// End:0xCB
		if(__NFUN_177__(TotalTime, float(0)))
		{
			__NFUN_280__(TotalTime, false);
		}
		bEnabled = true;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(string(self), "Trigger() MyPC="), string(MyPC)), " Current="), string(Current)));
	return;
}
