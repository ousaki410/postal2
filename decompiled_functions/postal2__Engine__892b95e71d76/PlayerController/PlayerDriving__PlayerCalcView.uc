Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerDriving.PlayerCalcView'
event PlayerCalcView()
{
	local @NULL ViewActor;

	ViewActor = ViewTarget;
	CameraLocation = ViewTarget.Location;
	// End:0x130
	if(__NFUN_114__(ViewTarget, Pawn))
	{
		// End:0x61
		if(__NFUN_129__(bBehindView))
		{
			CalcBehindView(CameraLocation, CameraRotation, __NFUN_171__(CameraDist, ViewTarget.default.CollisionRadius));			
		}
		else
		{
			DrivenVehicle = KVehicle(Pawn);
			CamView = DrivenVehicle.CamPos[DrivenVehicle.CamPosIndex];
			CameraRotation = Rotation;
			View = __NFUN_276__(CamView, ViewTarget.Rotation);
			__NFUN_223__(CameraLocation, View);
			CamLookAt = CameraLocation;
			View = __NFUN_276__(__NFUN_212__(vect(1.0000000, 0.0000000, 0.0000000), CamView.W), CameraRotation);
			__NFUN_224__(CameraLocation, View);
			// End:0x12E
			if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, CameraLocation, CamLookAt, false), none))
			{
				CameraLocation = HitLocation;
			}
		}
		return;
	}
	// End:0x148
	if(__NFUN_114__(ViewTarget, self))
	{
		CameraRotation = Rotation;
		return;
	}
	CameraRotation = ViewTarget.Rotation;
	// End:0x1C4
	if(bBehindView)
	{
		CameraLocation = __NFUN_215__(CameraLocation, __NFUN_213__(__NFUN_175__(ViewTarget.default.CollisionHeight, ViewTarget.CollisionHeight), vect(0.0000000, 0.0000000, 1.0000000)));
		CalcBehindView(CameraLocation, CameraRotation, __NFUN_171__(CameraDist, ViewTarget.default.CollisionRadius));
	}
	return;
}
