Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.xMuzzleFlashEmitter.SetEmitterSize'
simulated function SetEmitterSize()
{
	local float Size;

	// End:0x3C
	if(__NFUN_130__(__NFUN_181__(Size, float(0)), __NFUN_119__(Emitters[0], none)))
	{
		Emitters[0].StartSizeRange.X.Min = Size;
	}
	// End:0x78
	if(__NFUN_130__(__NFUN_181__(Size2, float(0)), __NFUN_119__(Emitters[0], none)))
	{
		Emitters[0].StartSizeRange.X.Max = Size2;
	}
	return;
}
