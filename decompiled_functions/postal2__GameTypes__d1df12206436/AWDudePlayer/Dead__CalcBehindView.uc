Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.Dead.CalcBehindView'
function CalcBehindView()
{
	local @NULL CameraLocation;

	// End:0x3F
	if(__NFUN_119__(Pawn, none))
	{
		DeadCalcBehindViewAW(Pawn.Location, Pawn.CollisionHeight, CameraLocation, CameraRotation, Dist);		
	}
	else
	{
		// End:0x7E
		if(__NFUN_119__(MyPawn, none))
		{
			DeadCalcBehindViewAW(MyPawn.Location, MyPawn.CollisionHeight, CameraLocation, CameraRotation, Dist);			
		}
		else
		{
			super.CalcBehindView(CameraLocation, CameraRotation, Dist);
		}
	}
	return;
}
