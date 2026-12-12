Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.SetupDeadAfterLoad'
function SetupDeadAfterLoad()
{
	local @NULL HitActor;

	// End:0x13
	if(__NFUN_119__(KParams, none))
	{
		bHadKarma = true;
	}
	KParams = none;
	__NFUN_262__(false, false, false);
	bCollideWorld = false;
	StartLoc = Location;
	__NFUN_184__(StartLoc.Z, float(1));
	EndLoc = Location;
	__NFUN_185__(EndLoc.Z, default.CollisionHeight);
	HitActor = __NFUN_277__(HitLocation, HitNormal, EndLoc, StartLoc, true);
	// End:0xC7
	if(__NFUN_119__(HitActor, none))
	{
		newloc = HitLocation;
		// End:0xB3
		if(__NFUN_255__(__NFUN_284__(), 'AWLoadedDying'))
		{
			__NFUN_184__(newloc.Z, default.CollisionHeight);			
		}
		else
		{
			__NFUN_184__(newloc.Z, default.CarcassCollisionHeight);
		}		
	}
	else
	{
		newloc = Location;
		// End:0xF0
		if(__NFUN_255__(__NFUN_284__(), 'LoadedDying'))
		{
			__NFUN_184__(newloc.Z, CollisionHeight);
		}
	}
	// End:0x11C
	if(__NFUN_130__(__NFUN_151__(Skins.Length, 0), __NFUN_119__(Skins[0], BurnSkin)))
	{
		PickSkin = Skins[0];
	}
	newme = __NFUN_278__(Class,,, newloc, PreRagdollRotation, PickSkin);
	// End:0x152
	if(__NFUN_119__(newme, none))
	{
		DeadGuySetup(self, newme);
	}
	__NFUN_279__();
	return;
}
