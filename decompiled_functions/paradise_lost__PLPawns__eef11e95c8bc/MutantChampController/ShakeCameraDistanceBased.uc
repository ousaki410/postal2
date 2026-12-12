Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.ShakeCameraDistanceBased'
function ShakeCameraDistanceBased()
{
	local float mag;

	con = Level.ControllerList;
	J0x14:

	// End:0x160 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x149
		if(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, ImpactLocation));
			// End:0x87
			if(__NFUN_177__(usedist, MaxShakeDist))
			{
				usedist = MaxShakeDist;
			}
			usemag = __NFUN_171__(__NFUN_172__(__NFUN_175__(MaxShakeDist, usedist), MaxShakeDist), mag);
			// End:0xB8
			if(__NFUN_176__(usemag, MinMagForShake))
			{
				return;
			}
			con.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), float(1)), vect(1.0000000, 1.0000000, 3.0000000)), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), vect(1.0000000, 1.0000000, 2.0000000)), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)));
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
