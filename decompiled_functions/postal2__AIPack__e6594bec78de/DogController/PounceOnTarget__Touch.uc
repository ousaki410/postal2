Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.PounceOnTarget.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = FPSPawn(Other);
	// End:0xEF
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_151__(otherpawn.Health, 0)), __NFUN_114__(otherpawn, Attacker)), __NFUN_129__(bHurtTarget)))
	{
		bHurtTarget = true;
		GiveUpCount = 0;
		Dir = __NFUN_215__(__NFUN_226__(__NFUN_216__(Other.Location, MyPawn.Location)), __NFUN_252__());
		HitPos = __NFUN_216__(Other.Location, __NFUN_213__(Other.CollisionRadius, Dir));
		otherpawn.TakeDamage(PounceDamage, MyPawn, HitPos, __NFUN_213__(float(50000), Dir), AttackDamageType);
		MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
	}
	return;
}
