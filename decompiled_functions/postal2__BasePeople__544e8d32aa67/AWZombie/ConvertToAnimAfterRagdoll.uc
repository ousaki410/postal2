Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.ConvertToAnimAfterRagdoll'
function ConvertToAnimAfterRagdoll()
{
	local bool bAfterLoad;

	// End:0x46
	if(__NFUN_129__(bAfterLoad))
	{
		usecoords = GetBoneCoords('MALE01 pelvis');
		userot = Rotator(usecoords.XAxis);
		PreRagdollRotation.Yaw = userot.Yaw;		
	}
	else
	{
		PreRagdollRotation = Rotation;
	}
	__NFUN_262__(false, false, false);
	bCollideWorld = false;
	StartLoc = Location;
	__NFUN_184__(StartLoc.Z, float(1));
	EndLoc = Location;
	__NFUN_185__(EndLoc.Z, float(200));
	HitActor = __NFUN_277__(HitLocation, HitNormal, EndLoc, StartLoc, true);
	// End:0xE2
	if(__NFUN_119__(HitActor, none))
	{
		newloc = HitLocation;
		__NFUN_184__(newloc.Z, __NFUN_171__(float(2), default.CollisionHeight));		
	}
	else
	{
		newloc = Location;
		__NFUN_184__(newloc.Z, __NFUN_171__(float(2), default.CollisionHeight));
	}
	// End:0x130
	if(__NFUN_130__(__NFUN_151__(Skins.Length, 0), __NFUN_119__(Skins[0], BurnSkin)))
	{
		PickSkin = Skins[0];
	}
	newme = __NFUN_278__(Class,,, newloc, PreRagdollRotation, PickSkin);
	// End:0x234
	if(__NFUN_119__(newme, none))
	{
		newme.PreRagdollRotation = newme.Rotation;
		newme.bPersistent = bPersistent;
		newme.bCanTeleportWithPlayer = bCanTeleportWithPlayer;
		newme.OldRagdollVersion = self;
		NewRagdollVersion = newme;
		newme.bHidden = true;
		SwapGuy(self, newme, false);
		// End:0x1FB
		if(__NFUN_119__(MyZombieHead, none))
		{
			MyZombieHead.SetZombieBody(newme);
		}
		// End:0x21A
		if(bAfterLoad)
		{
			newme.__NFUN_113__('RestartAfterUnRagdollLoad');
			__NFUN_279__();			
		}
		else
		{
			newme.__NFUN_113__('RestartAfterUnRagdoll');
			__NFUN_113__('RagdollAliveChanging');
		}		
	}
	else
	{
		// End:0x243
		if(bAfterLoad)
		{
			__NFUN_279__();			
		}
		else
		{
			__NFUN_113__('RagdollAlive');
		}
	}
	return;
}
