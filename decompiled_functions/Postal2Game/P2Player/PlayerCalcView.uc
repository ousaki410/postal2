Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWatchRocket.PlayerCalcView'
event PlayerCalcView()
{
	local @NULL ViewActor;

	// End:0x25
	if(__NFUN_132__(__NFUN_114__(ViewTarget, none), ViewTarget.bDeleteMe))
	{
		StopViewingRocketOrTarget();
	}
	ViewActor = ViewTarget;
	CameraLocation = ViewTarget.Location;
	CameraRotation = ViewTarget.Rotation;
	// End:0xB3
	if(bBehindView)
	{
		CameraLocation = __NFUN_215__(CameraLocation, __NFUN_213__(ViewTarget.CollisionHeight, vect(0.0000000, 0.0000000, 1.0000000)));
		CalcBehindView(CameraLocation, CameraRotation, __NFUN_171__(15.0000000, ViewTarget.default.CollisionRadius));		
	}
	else
	{
		CalcFirstPersonView(CameraLocation, CameraRotation);
	}
	return;
}
