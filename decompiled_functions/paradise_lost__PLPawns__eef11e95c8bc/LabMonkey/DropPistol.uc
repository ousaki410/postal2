Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkey.DropPistol'
function DropPistol()
{
	local @NULL PistolPickup;

	// End:0x0D
	if(__NFUN_114__(PistolBolton, none))
	{
		return;
	}
	// End:0x26
	if(__NFUN_119__(PistolPickupClass, none))
	{
		PistolPickup = __NFUN_278__(PistolPickupClass);
	}
	// End:0xE9
	if(__NFUN_119__(PistolPickup, none))
	{
		PistolPickup.AmmoGiveCount = int(RandRange(PistolPickup.DeadNPCAmmoGiveRange.Min, PistolPickup.DeadNPCAmmoGiveRange.Max));
		PistolPickup.__NFUN_3970__(2);
		PistolPickup.Velocity.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), PistolDropVelocity), __NFUN_171__(__NFUN_195__(), PistolDropVelocity));
		PistolPickup.Velocity.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), PistolDropVelocity), __NFUN_171__(__NFUN_195__(), PistolDropVelocity));
		PistolPickup.Velocity.Z = __NFUN_171__(__NFUN_195__(), PistolDropVelocity);
	}
	// End:0x100
	if(__NFUN_119__(PistolBolton, none))
	{
		PistolBolton.__NFUN_279__();
	}
	// End:0x117
	if(__NFUN_119__(PistolMuzzleFlash, none))
	{
		PistolMuzzleFlash.__NFUN_279__();
	}
	bMonkeyHasPistol = false;
	return;
}
