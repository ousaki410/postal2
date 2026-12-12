Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLDudePlayer.CalcBehindView'
function CalcBehindView()
{
	local @NULL CameraLocation;

	// End:0x83
	if(__NFUN_114__(ViewTarget, Pawn))
	{
		StartTrace = ViewTarget.Location;
		EndTrace = __NFUN_215__(StartTrace, Class'Postal2Extras.P2EMath'.static.GetOffset(CameraRotation, ThirdPersonCameraOffset));
		// End:0x75
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false), none))
		{
			CameraLocation = HitLocation;			
		}
		else
		{
			CameraLocation = EndTrace;
		}		
	}
	else
	{
		super(PlayerController).CalcBehindView(CameraLocation, CameraRotation, Dist);
	}
	return;
}
