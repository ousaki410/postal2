Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.DrawHorizTiledPieces'
final function DrawHorizTiledPieces()
{
	local @NULL C;

	Pieces[0] = T1;
	// End:0x24
	if(__NFUN_119__(T1.t, none))
	{
		PieceCount = 1;
	}
	Pieces[1] = T2;
	// End:0x49
	if(__NFUN_119__(T2.t, none))
	{
		PieceCount = 2;
	}
	Pieces[2] = T3;
	// End:0x6F
	if(__NFUN_119__(T3.t, none))
	{
		PieceCount = 3;
	}
	Pieces[3] = T4;
	// End:0x95
	if(__NFUN_119__(T4.t, none))
	{
		PieceCount = 4;
	}
	Pieces[4] = T5;
	// End:0xBB
	if(__NFUN_119__(T5.t, none))
	{
		PieceCount = 5;
	}
	j = 0;
	X = DestX;
	J0xCD:

	// End:0x1D6 [Loop If]
	if(__NFUN_176__(X, __NFUN_174__(DestX, DestW)))
	{
		L = __NFUN_175__(DestW, __NFUN_175__(X, DestX));
		R = Pieces[j];
		DrawStretchedTextureSegment(C, X, DestY, __NFUN_244__(__NFUN_171__(float(R.W), Scale), L), __NFUN_171__(float(R.H), Scale), float(R.X), float(R.Y), __NFUN_244__(float(R.W), __NFUN_172__(L, Scale)), float(R.H), R.t);
		__NFUN_184__(X, __NFUN_244__(__NFUN_171__(float(R.W), Scale), L));
		j = int(__NFUN_173__(float(__NFUN_146__(j, 1)), float(PieceCount)));
		// [Loop Continue]
		goto J0xCD;
	}
	return;
}
