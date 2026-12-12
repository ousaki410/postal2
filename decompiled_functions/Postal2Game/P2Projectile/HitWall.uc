Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Projectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0xAA
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		// End:0xA2
		if(__NFUN_119__(Mover(Wall), none))
		{
			// End:0x6F
			if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
			{
				Wall.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);				
			}
			else
			{
				Wall.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
			}
		}
		__NFUN_512__(1.0000000);
	}
	Explode(__NFUN_215__(Location, __NFUN_213__(ExploWallOut, HitNormal)), HitNormal);
	// End:0x106
	if(__NFUN_130__(__NFUN_119__(ExplosionDecal, none), __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer))))
	{
		__NFUN_278__(ExplosionDecal, self,, Location, Rotator(__NFUN_211__(HitNormal)));
	}
	return;
}
