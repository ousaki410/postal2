Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.DrawVertTiledPieces'
final function DrawVertTiledPieces()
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
	Y = DestY;
	J0xCD:

	// End:0x1D6 [Loop If]
	if(__NFUN_176__(Y, __NFUN_174__(DestY, DestH)))
	{
		L = __NFUN_175__(DestH, __NFUN_175__(Y, DestY));
		R = Pieces[j];
		DrawStretchedTextureSegment(C, DestX, Y, __NFUN_171__(float(R.W), Scale), __NFUN_244__(__NFUN_171__(float(R.H), Scale), L), float(R.X), float(R.Y), float(R.W), __NFUN_244__(float(R.H), __NFUN_172__(L, Scale)), R.t);
		__NFUN_184__(Y, __NFUN_244__(__NFUN_171__(float(R.H), Scale), L));
		j = int(__NFUN_173__(float(__NFUN_146__(j, 1)), float(PieceCount)));
		// [Loop Continue]
		goto J0xCD;
	}
	return;
}
