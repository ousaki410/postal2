Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDynaFOV.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0xCD
	if(bEnabled)
	{
		__NFUN_184__(Elapsed, __NFUN_171__(DeltaTime, direction));
		// End:0x62
		if(__NFUN_132__(__NFUN_177__(Elapsed, CycleTime), __NFUN_176__(Elapsed, 0.0000000)))
		{
			direction = __NFUN_169__(direction);
			__NFUN_184__(Elapsed, __NFUN_171__(__NFUN_171__(DeltaTime, direction), float(2)));
		}
		Current = __NFUN_174__(CycleBase, __NFUN_171__(__NFUN_187__(__NFUN_171__(__NFUN_175__(__NFUN_172__(Elapsed, CycleTime), 0.5000000), __NFUN_171__(float(2), 1.5707000))), CycleRange));
		MyPC.SetFOV(Current);
		__NFUN_231__(__NFUN_112__(__NFUN_168__(string(self), "Tick() Current="), string(Current)));
	}
	return;
}
