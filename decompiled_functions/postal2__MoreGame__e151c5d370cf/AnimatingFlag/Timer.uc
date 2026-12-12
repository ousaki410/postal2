Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.AnimatingFlag.Timer'
event Timer()
{
	local float CurrentTime;

	CurrentTime = Level.TimeSeconds;
	__NFUN_184__(ElapsedTime, __NFUN_175__(CurrentTime, LastTime));
	// End:0x42
	if(__NFUN_179__(ElapsedTime, CycleTime))
	{
		__NFUN_185__(ElapsedTime, CycleTime);
	}
	LastTime = CurrentTime;
	Percent = __NFUN_246__(__NFUN_172__(ElapsedTime, CycleTime), 0.0000000, 1.0000000);
	Degrees = __NFUN_171__(__NFUN_187__(__NFUN_171__(Percent, 6.2831850)), PlusMinusDegrees);
	newRot = OriginalRot;
	__NFUN_161__(newRot.Yaw, int(__NFUN_171__(__NFUN_172__(Degrees, 360.0000000), 65536.0000000)));
	__NFUN_299__(newRot);
	return;
}
