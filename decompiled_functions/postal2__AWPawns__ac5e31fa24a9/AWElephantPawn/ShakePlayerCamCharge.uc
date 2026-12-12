Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantPawn.ShakePlayerCamCharge'
function ShakePlayerCamCharge()
{
	local @NULL p2p;

	// End:0x120
	if(__NFUN_130__(__NFUN_119__(p2p.Pawn, none), __NFUN_155__(int(p2p.Pawn.Physics), int(2))))
	{
		usedist = __NFUN_225__(__NFUN_216__(p2p.Pawn.Location, Location));
		// End:0x120
		if(__NFUN_176__(usedist, 1000.0000000))
		{
			usemag = __NFUN_171__(__NFUN_172__(__NFUN_175__(1000.0000000, usedist), 1000.0000000), 80.0000000);
			p2p.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), 1.0000000), vect(1.0000000, 1.0000000, 2.0000000)), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(0.3000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), vect(1.0000000, 1.0000000, 2.0000000)), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(0.3000000, __NFUN_171__(usemag, 0.0200000)));
		}
	}
	return;
}
