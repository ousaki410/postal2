Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MoverSuper.MoverLooped'
function MoverLooped()
{
	TriggerEvent(LoopEvent, self, Instigator);
	// End:0x48
	if(__NFUN_119__(LoopSound, none))
	{
		__NFUN_264__(LoopSound, 0, __NFUN_172__(float(SoundVolume), 255.0000000), false, SoundRadius, __NFUN_172__(float(SoundPitch), 64.0000000));
	}
	return;
}
