Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFFlag.Drop'
function Drop()
{
	local @NULL newVel;

	OldHolder = Holder;
	RotationRate.Yaw = __NFUN_147__(__NFUN_167__(200000), 100000);
	RotationRate.Pitch = int(__NFUN_175__(float(__NFUN_167__(int(__NFUN_175__(float(200000), __NFUN_186__(float(RotationRate.Yaw)))))), __NFUN_171__(0.5000000, __NFUN_175__(float(200000), __NFUN_186__(float(RotationRate.Yaw))))));
	Velocity = __NFUN_213__(__NFUN_174__(0.2000000, __NFUN_195__()), __NFUN_215__(newVel, __NFUN_213__(__NFUN_171__(float(400), __NFUN_195__()), __NFUN_252__())));
	// End:0xB3
	if(PhysicsVolume.bWaterVolume)
	{
		__NFUN_221__(Velocity, 0.5000000);
	}
	super.Drop(Velocity);
	return;
}
