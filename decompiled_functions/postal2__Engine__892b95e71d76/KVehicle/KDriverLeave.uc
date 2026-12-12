Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.KVehicle.KDriverLeave'
event KDriverLeave()
{
	local @NULL PC;

	__NFUN_231__("Leaving Vehicle");
	// End:0x20
	if(__NFUN_114__(Driver, none))
	{
		return;
	}
	PC = PlayerController(Controller);
	PC.UnPossess();
	PC.Possess(Driver);
	Driver.PlayWaiting();
	Driver.bPhysicsAnimUpdate = Driver.default.bPhysicsAnimUpdate;
	Driver.Acceleration = vect(0.0000000, 0.0000000, 24000.0000000);
	Driver.__NFUN_3970__(2);
	Driver.__NFUN_298__(none);
	Driver.bCollideWorld = true;
	Driver.__NFUN_262__(true, true, true);
	Driver.__NFUN_267__(__NFUN_215__(Location, __NFUN_276__(ExitPos, Rotation)));
	Driver = none;
	Throttle = 0.0000000;
	Steering = 0.0000000;
	return;
}
