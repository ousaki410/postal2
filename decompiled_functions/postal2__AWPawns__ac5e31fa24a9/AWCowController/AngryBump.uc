Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowController.AngryBump'
function AngryBump()
{
	local @NULL Other;

	// End:0x27
	if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), SameGang(FPSPawn(Other))))
	{
		return false;
	}
	HitMomentum = __NFUN_212__(__NFUN_212__(MyPawn.Velocity, MyPawn.Mass), hitratio);
	HitMomentum.Z = 0.0000000;
	HitMomentum.Z = __NFUN_171__(__NFUN_225__(HitMomentum), __NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.3000000), 0.5000000));
	otherpawn = FPSPawn(Other);
	// End:0x24D
	if(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)))
	{
		// End:0x120
		if(__NFUN_130__(__NFUN_119__(PersonPawn(otherpawn), none), __NFUN_129__(__NFUN_132__(__NFUN_132__(otherpawn.bPlayer, otherpawn.__NFUN_303__('AuthorityFigure')), otherpawn.bPersistent))))
		{
			usedam = float(otherpawn.Health);			
		}
		else
		{
			usedam = TouchDamage;
		}
		Rot = Vector(MyPawn.Rotation);
		Dir = __NFUN_216__(Other.Location, MyPawn.Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		dot1 = __NFUN_219__(Rot, Dir);
		// End:0x203
		if(__NFUN_132__(__NFUN_177__(dot1, 0.8000000), __NFUN_177__(Other.CollisionRadius, 50.0000000)))
		{
			Other.TakeDamage(int(usedam), MyPawn, Other.Location, HitMomentum, AWCowPawn(MyPawn).MyDamage);
			return true;			
		}
		else
		{
			// End:0x24D
			if(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_119__(AnimalController(otherpawn.Controller), none)))
			{
				AnimalController(otherpawn.Controller).StartledBySomething(MyPawn);
				return true;
			}
		}
	}
	return false;
	return;
}
