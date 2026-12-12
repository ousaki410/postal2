Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Projectile.Touch'
singular simulated function Touch()
{
	local @NULL Other;

	// End:0x1CA
	if(__NFUN_132__(Other.bProjTarget, __NFUN_130__(Other.bBlockActors, Other.bBlockPlayers)))
	{
		// End:0x63
		if(__NFUN_217__(Velocity, vect(0.0000000, 0.0000000, 0.0000000)))
		{
			ProcessTouch(Other, Location);
			return;
		}
		bBeyondOther = __NFUN_177__(__NFUN_219__(Velocity, __NFUN_216__(Location, Other.Location)), float(0));
		VelDir = __NFUN_226__(Velocity);
		DirZ = __NFUN_193__(VelDir.Z);
		BackDist = __NFUN_174__(__NFUN_171__(Other.CollisionRadius, __NFUN_175__(float(1), DirZ)), __NFUN_171__(Other.CollisionHeight, DirZ));
		// End:0x10B
		if(bBeyondOther)
		{
			__NFUN_184__(BackDist, __NFUN_225__(__NFUN_216__(Location, Other.Location)));			
		}
		else
		{
			__NFUN_185__(BackDist, __NFUN_225__(__NFUN_216__(Location, Other.Location)));
		}
		HitActor = __NFUN_277__(HitLocation, HitNormal, Location, __NFUN_216__(Location, __NFUN_213__(__NFUN_171__(1.1000000, BackDist), VelDir)), true);
		// End:0x17E
		if(__NFUN_114__(HitActor, Other))
		{
			ProcessTouch(Other, HitLocation);			
		}
		else
		{
			// End:0x1BA
			if(bBeyondOther)
			{
				ProcessTouch(Other, __NFUN_216__(Other.Location, __NFUN_213__(Other.CollisionRadius, VelDir)));				
			}
			else
			{
				ProcessTouch(Other, Location);
			}
		}
	}
	return;
}
