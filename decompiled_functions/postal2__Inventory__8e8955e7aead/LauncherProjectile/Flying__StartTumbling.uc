Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.Flying.StartTumbling'
function StartTumbling()
{
	Acceleration = default.Acceleration;
	Velocity.X = __NFUN_172__(Velocity.X, float(2));
	Velocity.Y = __NFUN_172__(Velocity.Y, float(2));
	// End:0x6E
	if(__NFUN_177__(Velocity.Z, float(0)))
	{
		Velocity.Z = __NFUN_172__(Velocity.Z, float(2));
	}
	RotationRate.Pitch = -8000;
	RotationRate.Roll = 0;
	// End:0xA8
	if(__NFUN_119__(FTrail, none))
	{
		FTrail.__NFUN_279__();
		FTrail = none;
	}
	EmitSmokePuff(1.3000000);
	__NFUN_113__('Tumbling');
	// End:0xEB
	if(__NFUN_130__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_154__(int(Role), int(ROLE_Authority))))
	{
		ClientStartTumbling();
	}
	return;
}
