Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SuperChampController.ShredAttack.Touch'
event Touch()
{
	local @NULL Other;

	otherpawn = FPSPawn(Other);
	// End:0x119
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(otherpawn, none), __NFUN_114__(otherpawn, Attacker)), __NFUN_129__(bHurtTarget)))
	{
		bHurtTarget = true;
		GiveUpCount = 0;
		__NFUN_165__(AttackerHitCount);
		Dir = __NFUN_226__(__NFUN_216__(Other.Location, MyPawn.Location));
		HitPos = __NFUN_216__(Other.Location, __NFUN_213__(Other.CollisionRadius, Dir));
		// End:0xE0
		if(__NFUN_153__(AttackerHitCount, NumHitsToUpgradeDamage))
		{
			otherpawn.TakeDamage(PounceDamage, MyPawn, HitPos, __NFUN_213__(float(50000), __NFUN_252__()), UpgradedAttackDamageType);			
		}
		else
		{
			otherpawn.TakeDamage(PounceDamage, MyPawn, HitPos, __NFUN_213__(float(50000), __NFUN_252__()), AttackDamageType);
		}
		MakePeopleScared(Class'MoreGame.AnimalAttackMarker');
	}
	return;
}
