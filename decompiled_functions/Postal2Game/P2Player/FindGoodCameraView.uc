Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.FindGoodCameraView'
function FindGoodCameraView()
{
	local @NULL cameraLoc;

	ViewRotation.Roll = Rotation.Roll;
	ViewRotation.Yaw = __NFUN_156__(__NFUN_146__(Rotation.Yaw, 32768), 65535);
	ViewRotation.Pitch = 60000;
	tries = 0;
	besttry = 0;
	bestDist = 0.0000000;
	startYaw = ViewRotation.Yaw;
	tries = 0;
	J0x78:

	// End:0x10A [Loop If]
	if(__NFUN_150__(tries, 16))
	{
		cameraLoc = ViewTarget.Location;
		PlayerCalcView(ViewActor, cameraLoc, cameraRot);
		newdist = __NFUN_225__(__NFUN_216__(cameraLoc, ViewTarget.Location));
		// End:0xEF
		if(__NFUN_177__(newdist, bestDist))
		{
			bestDist = newdist;
			besttry = tries;
		}
		__NFUN_161__(ViewRotation.Yaw, 4096);
		__NFUN_165__(tries);
		// [Loop Continue]
		goto J0x78;
	}
	ViewRotation.Yaw = __NFUN_146__(startYaw, __NFUN_144__(besttry, 4096));
	__NFUN_299__(ViewRotation);
	return;
}
