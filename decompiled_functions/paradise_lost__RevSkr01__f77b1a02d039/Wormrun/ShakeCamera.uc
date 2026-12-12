Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:229 Names Offset:64 Exports Count:111 Exports Offset:21970 Imports Count:92 Imports Offset:21161
GUID:D0390EC149925878BD90B2ADAE8E6858
Generations Count:1
Performing command: 'obj decompile RevSkr01.Wormrun.ShakeCamera'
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

	// End:0x1B3 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x19C
		if(__NFUN_130__(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)), __NFUN_155__(int(con.Pawn.Physics), int(2))))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, Location));
			// End:0x19C
			if(__NFUN_176__(usedist, 2500.0000000))
			{
				usemag = __NFUN_171__(__NFUN_171__(__NFUN_172__(__NFUN_175__(2500.0000000, usedist), 2500.0000000), 0.1500000), mag);
				__NFUN_184__(usemag, __NFUN_171__(0.1500000, mag));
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
