Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.CanAttack'
function CanAttack()
{
	local @NULL Other;

	// End:0x23
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		return false;
	}
	MaxDist = MaxRange;
	// End:0x4B
	if(AmmoType.bInstantHit)
	{
		MaxDist = TraceDist;
	}
	// End:0x77
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Instigator.Location, Other.Location)), MaxDist))
	{
		return false;
	}
	// End:0x98
	if(__NFUN_129__(Instigator.Controller.__NFUN_514__(Other)))
	{
		return false;
	}
	__NFUN_229__(Instigator.Controller.Rotation, X, Y, Z);
	projStart = GetFireStart(X, Y, Z);
	// End:0x136
	if(AmmoType.bInstantHit)
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Other.Location, __NFUN_213__(Other.CollisionHeight, vect(0.0000000, 0.0000000, 0.7000000))), projStart, true);		
	}
	else
	{
		CheckDist = __NFUN_246__(AmmoType.ProjectileClass.default.speed, 600.0000000, __NFUN_225__(__NFUN_216__(Other.Location, Location)));
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(projStart, __NFUN_213__(CheckDist, __NFUN_226__(__NFUN_216__(__NFUN_215__(Other.Location, __NFUN_213__(Other.CollisionHeight, vect(0.0000000, 0.0000000, 0.7000000))), Location)))), projStart, true);
	}
	// End:0x22D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_114__(HitActor, Other)), __NFUN_130__(__NFUN_119__(Pawn(HitActor), none), __NFUN_150__(int(Instigator.Controller.AttitudeTo(Pawn(HitActor))), int(4)))))
	{
		return true;
	}
	return false;
	return;
}
