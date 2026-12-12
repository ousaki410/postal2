Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeapon.UpdateFire'
function UpdateFire()
{
	local float DeltaTime;

	// End:0x19
	if(__NFUN_154__(int(FiringModes[0].FireType), int(0)))
	{
		return;
	}
	// End:0x53
	if(bNPCMountedWeaponUser)
	{
		FiringModes[0].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[0].FireElapsedTime, DeltaTime), FiringModes[0].NPCFireInterval);		
	}
	else
	{
		FiringModes[0].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[0].FireElapsedTime, DeltaTime), FiringModes[0].FireInterval);
	}
	// End:0x145
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()), __NFUN_132__(__NFUN_130__(bNPCMountedWeaponUser, __NFUN_180__(FiringModes[0].FireElapsedTime, FiringModes[0].NPCFireInterval)), __NFUN_130__(__NFUN_129__(bNPCMountedWeaponUser), __NFUN_180__(FiringModes[0].FireElapsedTime, FiringModes[0].FireInterval)))))
	{
		switch(FiringModes[0].FireType)
		{
			// End:0x113
			case 1:
				TraceFire(0);
				// End:0x125
				break;
			// End:0x122
			case 2:
				ProjectileFire(0);
				// End:0x125
				break;
			// End:0xFFFF
			default:
				break;
		}
		PlayFiringSound(0);
		PlayFiringEffects(0);
		FiringModes[0].FireElapsedTime = 0.0000000;
	}
	return;
}
