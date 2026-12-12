Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupDeadAfterLoad'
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
		if(__NFUN_255__(__NFUN_284__(), 'LoadedDying'))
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
	// End:0x2B5
	if(__NFUN_119__(newme, none))
	{
		newme.bPostLoadCalled = true;
		newme.Health = 0;
		newme.bHidden = true;
		newme.PreRagdollRotation = newme.Rotation;
		newme.bPersistent = bPersistent;
		newme.bCanTeleportWithPlayer = bCanTeleportWithPlayer;
		cham = P2GameInfo(Level.Game).GetChameleon();
		// End:0x222
		if(__NFUN_119__(cham, none))
		{
			cham.UseCurrentSkin(newme);
			newme.HeadSkin = none;
			newme.SetupHead();
		}
		// End:0x261
		if(__NFUN_114__(myHead, none))
		{
			newme.DestroyHeadBoltons();
			newme.myHead.__NFUN_279__();
			newme.myHead = none;
		}
		// End:0x28F
		if(__NFUN_130__(__NFUN_151__(Skins.Length, 0), __NFUN_114__(Skins[0], BurnSkin)))
		{
			newme.SwapToBurnVictim();
		}
		newme.bReportDeath = bReportDeath;
		newme.__NFUN_113__('LoadedDying');
	}
	__NFUN_279__();
	return;
}
