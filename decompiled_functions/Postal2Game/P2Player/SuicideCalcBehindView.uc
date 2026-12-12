Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SuicideCalcBehindView'
function SuicideCalcBehindView()
{
	local @NULL CameraLocation;

	// End:0x10F
	if(__NFUN_119__(Pawn, none))
	{
		checkcoords = Pawn.GetBoneCoords('MALE01 head');
		CameraLocation = checkcoords.Origin;
		CameraRotation = Rotation;
		// End:0x7A
		if(__NFUN_130__(__NFUN_150__(CameraRotation.Pitch, 45000), __NFUN_151__(CameraRotation.Pitch, 10500)))
		{
			CameraRotation.Pitch = 10500;
		}
		View = __NFUN_276__(vect(1.0000000, 0.0000000, 0.0000000), CameraRotation);
		// End:0xEB
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, __NFUN_216__(CameraLocation, __NFUN_213__(__NFUN_174__(Dist, float(30)), Vector(CameraRotation))), CameraLocation), none))
		{
			ViewDist = __NFUN_244__(__NFUN_219__(__NFUN_216__(CameraLocation, HitLocation), View), Dist);			
		}
		else
		{
			ViewDist = Dist;
		}
		__NFUN_224__(CameraLocation, __NFUN_213__(__NFUN_175__(ViewDist, float(30)), View));
	}
	return;
}
