Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.Tile'
final function Tile()
{
	local @NULL C;

	X = 0;
	Y = 0;
	J0x0E:

	// End:0x85 [Loop If]
	if(__NFUN_176__(float(X), WinWidth))
	{
		J0x1F:

		// End:0x66 [Loop If]
		if(__NFUN_176__(float(Y), WinHeight))
		{
			DrawClippedTexture(C, float(X), float(Y), t);
			__NFUN_161__(Y, t.VSize);
			// [Loop Continue]
			goto J0x1F;
		}
		__NFUN_161__(X, t.USize);
		Y = 0;
		// [Loop Continue]
		goto J0x0E;
	}
	return;
}
