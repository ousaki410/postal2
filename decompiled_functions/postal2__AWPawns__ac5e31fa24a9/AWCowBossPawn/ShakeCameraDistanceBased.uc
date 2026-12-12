Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.ShakeCameraDistanceBased'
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
