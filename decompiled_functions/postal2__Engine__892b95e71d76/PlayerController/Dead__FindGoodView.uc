Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.Dead.FindGoodView'
function FindGoodView()
{
	local @NULL cameraLoc;

	ViewRotation = Rotation;
	ViewRotation.Pitch = 56000;
	tries = 0;
	besttry = 0;
	bestDist = 0.0000000;
	startYaw = ViewRotation.Yaw;
	tries = 0;
	J0x4B:

	// End:0xDD [Loop If]
	if(__NFUN_150__(tries, 16))
	{
		cameraLoc = ViewTarget.Location;
		PlayerCalcView(ViewActor, cameraLoc, cameraRot);
		newdist = __NFUN_225__(__NFUN_216__(cameraLoc, ViewTarget.Location));
		// End:0xC2
		if(__NFUN_177__(newdist, bestDist))
		{
			bestDist = newdist;
			besttry = tries;
		}
		__NFUN_161__(ViewRotation.Yaw, 4096);
		__NFUN_165__(tries);
		// [Loop Continue]
		goto J0x4B;
	}
	ViewRotation.Yaw = __NFUN_146__(startYaw, __NFUN_144__(besttry, 4096));
	__NFUN_299__(ViewRotation);
	return;
}
