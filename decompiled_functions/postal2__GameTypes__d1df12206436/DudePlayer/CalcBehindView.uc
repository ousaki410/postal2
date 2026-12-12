Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.CalcBehindView'
function CalcBehindView()
{
	local @NULL CameraLocation;

	// End:0x15B
	if(__NFUN_130__(__NFUN_114__(ViewTarget, Pawn), ThirdPersonView))
	{
		ViewDist = __NFUN_171__(BehindViewCameraDist, Pawn.default.CollisionRadius);
		CameraRotation = Rotation;
		StartTrace = ViewTarget.Location;
		EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, Class'Postal2Extras.P2EMath'.static.GetOffset(CameraRotation, ThirdPersonCameraOffset)), ShakeOffset);
		// End:0xAD
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false), none))
		{
			CameraLocation = HitLocation;			
		}
		else
		{
			CameraLocation = EndTrace;
		}
		View = __NFUN_276__(vect(1.0000000, 0.0000000, 0.0000000), CameraRotation);
		// End:0x129
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, __NFUN_216__(EndTrace, __NFUN_213__(__NFUN_174__(ViewDist, float(30)), Vector(CameraRotation))), StartTrace), none))
		{
			ViewDist = __NFUN_244__(__NFUN_219__(__NFUN_216__(EndTrace, HitLocation), View), Dist);			
		}
		else
		{
			ViewDist = ViewDist;
		}
		__NFUN_224__(CameraLocation, __NFUN_213__(__NFUN_175__(ViewDist, float(30)), View));
		TPPlayerCameraLocation = CameraLocation;		
	}
	else
	{
		super(PlayerController).CalcBehindView(CameraLocation, CameraRotation, Dist);
	}
	return;
}
