Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerCalcView'
event PlayerCalcView()
{
	local @NULL ViewActor;

	// End:0x55
	if(__NFUN_132__(__NFUN_114__(ViewTarget, none), ViewTarget.bDeleteMe))
	{
		// End:0x4E
		if(__NFUN_130__(__NFUN_119__(Pawn, none), __NFUN_129__(Pawn.bDeleteMe)))
		{
			SetViewTarget(Pawn);			
		}
		else
		{
			SetViewTarget(self);
		}
	}
	ViewActor = ViewTarget;
	CameraLocation = ViewTarget.Location;
	// End:0xC6
	if(__NFUN_114__(ViewTarget, Pawn))
	{
		// End:0xB4
		if(bBehindView)
		{
			CalcBehindView(CameraLocation, CameraRotation, __NFUN_171__(CameraDist, Pawn.default.CollisionRadius));			
		}
		else
		{
			CalcFirstPersonView(CameraLocation, CameraRotation);
		}
		return;
	}
	// End:0x10B
	if(__NFUN_114__(ViewTarget, self))
	{
		// End:0xFE
		if(__NFUN_130__(bCameraPositionLocked, __NFUN_119__(CheatManager, none)))
		{
			CameraRotation = CheatManager.LockedRotation;			
		}
		else
		{
			CameraRotation = Rotation;
		}
		return;
	}
	CameraRotation = ViewTarget.Rotation;
	PTarget = Pawn(ViewTarget);
	// End:0x214
	if(__NFUN_119__(PTarget, none))
	{
		// End:0x1CC
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			// End:0x184
			if(PTarget.IsPlayerPawn())
			{
				PTarget.SetViewRotation(TargetViewRotation);
				CameraRotation = TargetViewRotation;
			}
			PTarget.EyeHeight = TargetEyeHeight;
			// End:0x1C9
			if(__NFUN_119__(PTarget.Weapon, none))
			{
				PTarget.Weapon.PlayerViewOffset = TargetWeaponViewOffset;
			}			
		}
		else
		{
			// End:0x1F3
			if(PTarget.IsPlayerPawn())
			{
				CameraRotation = PTarget.GetViewRotation();
			}
		}
		// End:0x214
		if(__NFUN_129__(bBehindView))
		{
			__NFUN_223__(CameraLocation, PTarget.EyePosition());
		}
	}
	// End:0x27C
	if(bBehindView)
	{
		CameraLocation = __NFUN_215__(CameraLocation, __NFUN_213__(__NFUN_175__(ViewTarget.default.CollisionHeight, ViewTarget.CollisionHeight), vect(0.0000000, 0.0000000, 1.0000000)));
		CalcBehindView(CameraLocation, CameraRotation, __NFUN_171__(CameraDist, ViewTarget.default.CollisionRadius));
	}
	return;
}
