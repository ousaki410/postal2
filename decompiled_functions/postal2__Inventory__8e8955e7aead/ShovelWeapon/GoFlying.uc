Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShovelWeapon.GoFlying'
function GoFlying()
{
	local @NULL StartTrace;

	// End:0x11
	if(__NFUN_119__(Class, Class'Inventory.ShovelWeapon'))
	{
		return;
	}
	// End:0x2C
	if(__NFUN_155__(int(Instigator.Physics), int(2)))
	{
		return;
	}
	GroundTest = StartTrace;
	__NFUN_185__(GroundTest.Z, float(2000));
	VelAdd = __NFUN_226__(__NFUN_216__(StartTrace, EndTrace));
	// End:0x97
	if(bAltFiring)
	{
		VelAdd.X = 0.0000000;
		VelAdd.Y = 0.0000000;
		VelAdd.Z = 1.0000000;
	}
	__NFUN_221__(VelAdd, float(1000));
	__NFUN_223__(Instigator.Velocity, VelAdd);
	// End:0xF2
	if(__NFUN_177__(Instigator.Velocity.X, float(1500)))
	{
		Instigator.Velocity.X = 1500.0000000;
	}
	// End:0x12A
	if(__NFUN_177__(Instigator.Velocity.Y, float(1500)))
	{
		Instigator.Velocity.Y = 1500.0000000;
	}
	// End:0x162
	if(__NFUN_177__(Instigator.Velocity.Z, float(1500)))
	{
		Instigator.Velocity.Z = 1500.0000000;
	}
	// End:0x19A
	if(__NFUN_176__(Instigator.Velocity.X, float(-1500)))
	{
		Instigator.Velocity.X = -1500.0000000;
	}
	// End:0x1D2
	if(__NFUN_176__(Instigator.Velocity.Y, float(-1500)))
	{
		Instigator.Velocity.Y = -1500.0000000;
	}
	// End:0x20A
	if(__NFUN_176__(Instigator.Velocity.Z, float(-1500)))
	{
		Instigator.Velocity.Z = -1500.0000000;
	}
	// End:0x248
	if(__NFUN_548__(GroundTest, StartTrace))
	{
		Instigator.Velocity.Z = __NFUN_244__(Instigator.Velocity.Z, 0.0000000);
	}
	// End:0x26F
	if(__NFUN_154__(int(Instigator.Physics), int(1)))
	{
		Instigator.__NFUN_3970__(2);
	}
	return;
}
