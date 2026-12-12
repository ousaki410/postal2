Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowButton.DrawRegion'
function DrawRegion()
{
	local @NULL C;

	// End:0x60
	if(bStretched)
	{
		DrawStretchedTextureSegment(C, X, Y, WinWidth, WinHeight, float(Reg.X), float(Reg.Y), float(Reg.W), float(Reg.H), Tex);		
	}
	else
	{
		DrawStretchedTextureSegment(C, X, Y, __NFUN_171__(float(Reg.W), RegionScale), __NFUN_171__(float(Reg.H), RegionScale), float(Reg.X), float(Reg.Y), float(Reg.W), float(Reg.H), Tex);
	}
	return;
}
