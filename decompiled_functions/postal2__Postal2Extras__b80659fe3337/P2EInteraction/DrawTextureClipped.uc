Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.DrawTextureClipped'
function DrawTextureClipped()
{
	local @NULL Canvas;

	// End:0x8C
	if(__NFUN_119__(Tex, none))
	{
		Canvas.__NFUN_468__(Tex, __NFUN_171__(__NFUN_171__(float(Tex.USize), Scale.X), CanvasScale), __NFUN_171__(__NFUN_171__(float(Tex.VSize), Scale.Y), CanvasScale), 0.0000000, 0.0000000, float(Tex.USize), float(Tex.VSize));
	}
	return;
}
