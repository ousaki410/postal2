Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Projectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x5B
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		// End:0x53
		if(__NFUN_119__(Mover(Wall), none))
		{
			Wall.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
		}
		__NFUN_512__(1.0000000);
	}
	Explode(__NFUN_215__(Location, __NFUN_213__(ExploWallOut, HitNormal)), HitNormal);
	// End:0xB7
	if(__NFUN_130__(__NFUN_119__(ExplosionDecal, none), __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer))))
	{
		__NFUN_278__(ExplosionDecal, self,, Location, Rotator(__NFUN_211__(HitNormal)));
	}
	return;
}
