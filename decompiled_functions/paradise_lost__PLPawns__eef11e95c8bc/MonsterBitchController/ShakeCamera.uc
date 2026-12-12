Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.ShakeCamera'
function ShakeCamera()
{
	local float mag;

	// End:0x19
	if(__NFUN_177__(mag, float(200)))
	{
		mag = 200.0000000;
	}
	con = Level.ControllerList;
	J0x2D:

	// End:0x198 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x181
		if(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, MyPawn.Location));
			// End:0x181
			if(__NFUN_176__(usedist, 5000.0000000))
			{
				usemag = __NFUN_171__(__NFUN_171__(__NFUN_172__(__NFUN_175__(5000.0000000, usedist), 5000.0000000), 0.3500000), mag);
				__NFUN_184__(usemag, __NFUN_171__(0.4500000, mag));
				Rotv = vect(1.0000000, 1.0000000, 1.0000000);
				Offsetv = vect(1.0000000, 1.0000000, 1.0000000);
				con.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), 1.0000000), Rotv), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), Offsetv), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)));
			}
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}
