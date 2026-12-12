Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.CheckHammerGetsStuckProj'
function CheckHammerGetsStuckProj()
{
	local @NULL Other;

	// End:0xB8
	if(__NFUN_130__(__NFUN_119__(HammerStuckClass, none), __NFUN_151__(Health, 0)))
	{
		Rot = Vector(Rotation);
		Dir = __NFUN_216__(Other.Location, Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		dot1 = __NFUN_219__(Rot, Dir);
		// End:0xB8
		if(__NFUN_176__(dot1, -0.9000000))
		{
			// End:0xB8
			if(__NFUN_130__(__NFUN_119__(AWCowController(Controller), none), __NFUN_114__(StuckHammer, none)))
			{
				HammerGetsStuck();
				AWCowController(Controller).__NFUN_113__('ButtHit');
				return true;
			}
		}
	}
	return false;
	return;
}
