Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.DoClose'
function DoClose()
{
	// End:0x14
	if(bUsedAsDoor)
	{
		MoveTime = default.MoveTime;
	}
	bOpen = false;
	bOpening = false;
	bDelaying = false;
	InterpolateTo(byte(__NFUN_250__(int(KeyUseMin), __NFUN_147__(int(KeyNum), 1))), MoveTime);
	__NFUN_264__(ClosingSound, 0, __NFUN_172__(float(SoundVolume), 255.0000000), false, SoundRadius, __NFUN_172__(float(SoundPitch), 64.0000000));
	UntriggerEvent(Event, self, Instigator);
	AmbientSound = MoveAmbientSound;
	return;
}
