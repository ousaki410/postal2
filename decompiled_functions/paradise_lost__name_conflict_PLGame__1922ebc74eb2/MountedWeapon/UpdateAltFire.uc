Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.UpdateAltFire'
function UpdateAltFire()
{
	local float DeltaTime;

	// End:0x19
	if(__NFUN_154__(int(FiringModes[1].FireType), int(0)))
	{
		return;
	}
	// End:0x53
	if(bNPCMountedWeaponUser)
	{
		FiringModes[1].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[1].FireElapsedTime, DeltaTime), FiringModes[1].NPCFireInterval);		
	}
	else
	{
		FiringModes[1].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[1].FireElapsedTime, DeltaTime), FiringModes[1].FireInterval);
	}
	// End:0x145
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()), __NFUN_132__(__NFUN_130__(bNPCMountedWeaponUser, __NFUN_180__(FiringModes[1].FireElapsedTime, FiringModes[1].NPCFireInterval)), __NFUN_130__(__NFUN_129__(bNPCMountedWeaponUser), __NFUN_180__(FiringModes[1].FireElapsedTime, FiringModes[1].FireInterval)))))
	{
		switch(FiringModes[1].FireType)
		{
			// End:0x113
			case 1:
				TraceFire(1);
				// End:0x125
				break;
			// End:0x122
			case 2:
				ProjectileFire(1);
				// End:0x125
				break;
			// End:0xFFFF
			default:
				break;
		}
		PlayFiringSound(1);
		PlayFiringEffects(1);
		FiringModes[1].FireElapsedTime = 0.0000000;
	}
	return;
}
