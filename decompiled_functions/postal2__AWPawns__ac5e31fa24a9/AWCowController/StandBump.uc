Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowController.StandBump'
event StandBump()
{
	local @NULL Other;

	// End:0xCD
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(PeoplePart(Other), none), __NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_114__(AWCowPawn(Other), none))), __NFUN_119__(Projectile(Other), none)))
	{
		Rot = Vector(MyPawn.Rotation);
		Dir = __NFUN_216__(Other.Location, MyPawn.Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		dot1 = __NFUN_219__(Rot, Dir);
		// End:0xCD
		if(__NFUN_176__(dot1, -0.5000000))
		{
			__NFUN_113__('KickBack');
			StateChange = 1;
		}
	}
	return;
}
