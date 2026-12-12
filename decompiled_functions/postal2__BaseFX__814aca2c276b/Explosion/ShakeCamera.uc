Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Explosion.ShakeCamera'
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

	// End:0x1EB [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x1D4
		if(__NFUN_130__(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)), __NFUN_155__(int(con.Pawn.Physics), int(2))))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, Location));
			// End:0x1D4
			if(__NFUN_176__(usedist, 2500.0000000))
			{
				usemag = __NFUN_171__(__NFUN_171__(__NFUN_172__(__NFUN_175__(2500.0000000, usedist), 2500.0000000), 0.3500000), mag);
				__NFUN_184__(usemag, __NFUN_171__(0.2500000, mag));
				// End:0x12B
				if(__NFUN_176__(usedist, ExplosionRadius))
				{
					Rotv = vect(1.0000000, 1.0000000, 2.0000000);
					Offsetv = vect(1.0000000, 1.0000000, 2.5000000);					
				}
				else
				{
					Rotv = vect(1.0000000, 1.0000000, 1.0000000);
					Offsetv = vect(1.0000000, 1.0000000, 1.0000000);
				}
				con.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), 1.0000000), Rotv), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), Offsetv), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)));
			}
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}
