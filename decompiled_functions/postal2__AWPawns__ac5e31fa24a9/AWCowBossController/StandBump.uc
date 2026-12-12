Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.StandBump'
event StandBump()
{
	local @NULL Other;

	// End:0x73
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_132__(__NFUN_119__(Other.Owner, Pawn), AWCowBossPawn(MyPawn).bFireFootsteps)))
	{
		TakeDamage(int(touchdnum), MyPawn, Other.Location, vect(0.0000000, 0.0000000, 1.0000000), touchdtype);		
	}
	else
	{
		// End:0xB9
		if(__NFUN_132__(__NFUN_132__(__NFUN_119__(PeoplePart(Other), none), __NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_114__(AWCowPawn(Other), none))), __NFUN_119__(Projectile(Other), none)))
		{
		}
	}
	return;
}
