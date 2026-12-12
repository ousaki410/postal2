Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.KVehicle.KDriverEnter'
event KDriverEnter()
{
	local @NULL P;

	__NFUN_231__("Entering Vehicle");
	Driver = P;
	PC = PlayerController(P.Controller);
	PC.UnPossess();
	PC.Possess(self);
	PC.__NFUN_113__('PlayerDriving');
	Driver.__NFUN_262__(false, false, false);
	Driver.bCollideWorld = false;
	Driver.bPhysicsAnimUpdate = false;
	Driver.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	Driver.__NFUN_3970__(0);
	Driver.__NFUN_298__(self);
	return;
}
