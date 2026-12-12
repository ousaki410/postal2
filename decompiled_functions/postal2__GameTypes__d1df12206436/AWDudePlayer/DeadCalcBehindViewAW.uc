Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.DeadCalcBehindViewAW'
function DeadCalcBehindViewAW()
{
	local @NULL UseLoc;

	CameraLocation = UseLoc;
	__NFUN_184__(CameraLocation.Z, CollHeight);
	CameraRotation = Rotation;
	View = __NFUN_276__(vect(1.0000000, 0.0000000, 0.0000000), CameraRotation);
	// End:0x98
	if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, __NFUN_216__(CameraLocation, __NFUN_213__(__NFUN_174__(Dist, float(30)), Vector(CameraRotation))), CameraLocation), none))
	{
		ViewDist = __NFUN_244__(__NFUN_219__(__NFUN_216__(CameraLocation, HitLocation), View), Dist);		
	}
	else
	{
		ViewDist = Dist;
	}
	__NFUN_224__(CameraLocation, __NFUN_213__(__NFUN_175__(ViewDist, float(30)), View));
	return;
}
