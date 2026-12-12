Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xMuzzleFlashEmitter.SetEmitterScale'
simulated function SetEmitterScale()
{
	local float Scale;

	// End:0x39
	if(__NFUN_130__(__NFUN_181__(Scale, float(0)), __NFUN_119__(Emitters[0], none)))
	{
		Emitters[0].SizeScale[0].RelativeSize = Scale;
	}
	// End:0x72
	if(__NFUN_130__(__NFUN_181__(Scale2, float(0)), __NFUN_119__(Emitters[0], none)))
	{
		Emitters[0].SizeScale[1].RelativeSize = Scale2;
	}
	// End:0xAB
	if(__NFUN_130__(__NFUN_181__(Time, float(0)), __NFUN_119__(Emitters[0], none)))
	{
		Emitters[0].SizeScale[1].RelativeTime = Time;
	}
	return;
}
