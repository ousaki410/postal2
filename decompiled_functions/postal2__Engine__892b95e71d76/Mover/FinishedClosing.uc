Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.FinishedClosing'
function FinishedClosing()
{
	__NFUN_264__(ClosedSound, 0, __NFUN_172__(float(SoundVolume), 255.0000000), false, SoundRadius, __NFUN_172__(float(SoundPitch), 64.0000000));
	// End:0x46
	if(__NFUN_119__(SavedTrigger, none))
	{
		SavedTrigger.EndEvent();
	}
	SavedTrigger = none;
	Instigator = none;
	// End:0x6E
	if(__NFUN_119__(myMarker, none))
	{
		myMarker.MoverClosed();
	}
	bClosed = true;
	FinishNotify();
	return;
}
