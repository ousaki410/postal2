Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.HandleExplosion'
function HandleExplosion()
{
	local int Damage;

	userand = __NFUN_167__(7);
	switch(userand)
	{
		// End:0x39
		case 0:
			HandleSever(instigatedBy, Momentum, DamageType, 2, Damage, HitLocation);
			// End:0x120
			break;
		// End:0x60
		case 1:
			HandleSever(instigatedBy, Momentum, DamageType, 0, Damage, HitLocation);
			// End:0x120
			break;
		// End:0x89
		case 2:
			HandleSever(instigatedBy, Momentum, DamageType, 6, Damage, HitLocation);
			// End:0x120
			break;
		// End:0xB2
		case 3:
			HandleSever(instigatedBy, Momentum, DamageType, 4, Damage, HitLocation);
			// End:0x120
			break;
		// End:0xF1
		case 4:
			// End:0xEE
			if(__NFUN_130__(__NFUN_129__(bMissingTopHalf), __NFUN_129__(bMissingBottomHalf)))
			{
				ChopInHalf(instigatedBy, DamageType, Momentum, Damage, HitLocation);
			}
			// End:0x120
			break;
		// End:0x11D
		case 5:
			HandleSever(instigatedBy, Momentum, DamageType, -1, Damage, HitLocation);
			// End:0x120
			break;
		// End:0xFFFF
		default:
			break;
	}
	PreRagdollRotation = Rotation;
	// End:0x14C
	if(__NFUN_130__(__NFUN_114__(KParams, none), AllowRagdoll(DamageType)))
	{
		GetKarmaSkeleton();
	}
	// End:0x219
	if(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_119__(KarmaParamsSkel(KParams), none)))
	{
		usevel = __NFUN_213__(DeathVelMag, __NFUN_226__(__NFUN_214__(Momentum, Mass)));
		// End:0x1EE
		if(__NFUN_155__(int(Physics), int(14)))
		{
			ShouldCrouch(false);
			ShouldDeathCrawl(false);
			StopAnimating();
			bPhysicsAnimUpdate = false;
			__NFUN_3970__(14);
			KWake();
			CapKarmaMomentum(Momentum, DamageType, 1.0000000, 1.0000000);
			KSetSkelVel(usevel);
		}
		KAddImpulse(Momentum, HitLocation);
		LambController(Controller).DoLiveRagdoll();
		__NFUN_113__('RagdollAlive');
	}
	return;
}
