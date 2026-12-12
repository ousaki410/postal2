Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWatchRocket.CalcFirstPersonView'
function CalcFirstPersonView()
{
	local @NULL CameraLocation;

	__NFUN_229__(ViewTarget.Rotation, X1, Y1, z1);
	CameraRotation = ViewTarget.Rotation;
	// End:0x83
	if(__NFUN_119__(Projectile(ViewTarget), none))
	{
		CameraLocation = __NFUN_215__(__NFUN_215__(__NFUN_215__(CameraLocation, ShakeOffset), __NFUN_213__(-20.0000000, X1)), __NFUN_213__(10.0000000, z1));
		CameraLocation = __NFUN_215__(CameraLocation, __NFUN_252__());		
	}
	else
	{
		CameraLocation = __NFUN_215__(__NFUN_215__(__NFUN_215__(CameraLocation, ShakeOffset), __NFUN_213__(5.0000000, X1)), __NFUN_213__(5.0000000, z1));
	}
	return;
}
