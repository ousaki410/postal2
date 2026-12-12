Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.PostBeginPlay'
simulated function PostBeginPlay()
{
	local @NULL SpawnLoc;

	super.PostBeginPlay();
	OriginalRotation = Rotation;
	AimRotation = Rotation;
	MountedWeaponCamera = __NFUN_278__(Class'(name_conflict)_PLGame.MountedWeaponCamera',,,, Rotation);
	// End:0x72
	if(__NFUN_114__(MountedWeaponCamera, none))
	{
		__NFUN_231__(__NFUN_112__(string(self), ": ERROR: Failed to spawn MountedWeaponCamera"));
	}
	SpawnLoc = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(OriginalRotation, TriggerOffset));
	MountedWeaponTrigger = __NFUN_278__(Class'(name_conflict)_PLGame.MountedWeaponTrigger',,, SpawnLoc);
	// End:0xF3
	if(__NFUN_119__(MountedWeaponTrigger, none))
	{
		MountedWeaponTrigger.MountedWeapon = self;
		MountedWeaponTrigger.Message = Message;
		MountedWeaponTrigger.HUDIcon = HUDIcon;		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(string(self), ": ERROR: Failed to spawn MountedWeaponTrigger"));
	}
	FiringModes[0].FireElapsedTime = FiringModes[0].FireInterval;
	FiringModes[1].FireElapsedTime = FiringModes[1].FireInterval;
	// End:0x1A6
	if(__NFUN_130__(__NFUN_132__(__NFUN_154__(int(FiringModes[0].FireType), int(1)), __NFUN_154__(int(FiringModes[1].FireType), int(1))), __NFUN_119__(BulletHitPackClass, none)))
	{
		BulletHitPack = __NFUN_278__(BulletHitPackClass);
	}
	// End:0x1BA
	if(bThirdPersonDebugMode)
	{
		CameraFOV = 0.0000000;
	}
	return;
}
