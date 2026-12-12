Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.ShakeCameraDistanceBased'
function ShakeCameraDistanceBased()
{
	local float mag;

	con = Level.ControllerList;
	J0x14:

	// End:0x185 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x16E
		if(__NFUN_130__(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)), __NFUN_155__(int(con.Pawn.Physics), int(2))))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, Location));
			// End:0xAB
			if(__NFUN_177__(usedist, 2000.0000000))
			{
				usedist = 2000.0000000;
			}
			usemag = __NFUN_171__(__NFUN_172__(__NFUN_175__(2000.0000000, usedist), 2000.0000000), mag);
			// End:0xDB
			if(__NFUN_176__(usemag, float(20)))
			{
				return;
			}
			con.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), 1.0000000), vect(1.0000000, 1.0000000, 3.0000000)), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), vect(1.0000000, 1.0000000, 2.0000000)), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)));
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
