Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.Animate'
exec function Animate()
{
	local name Anim;

	// End:0xBC
	if(FPSPlayer(Outer).DebugEnabled())
	{
		// End:0x2F
		if(__NFUN_180__(A, float(0)))
		{
			A = 1.0000000;
		}
		// End:0x47
		if(__NFUN_180__(B, float(0)))
		{
			B = 0.1500000;
		}
		// End:0x98
		if(__NFUN_254__(Anim, 's_laugh'))
		{
			P2Pawn(Outer.Pawn).Say(P2Pawn(Outer.Pawn).myDialog.lLaughing);
		}
		Outer.Pawn.__NFUN_259__(Anim, A, B);
	}
	return;
}
