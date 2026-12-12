Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Vehicle.Tick'
function Tick()
{
	local float DeltaTime;

	bUpdating = false;
	i = 0;
	J0x0F:

	// End:0x75 [Loop If]
	if(__NFUN_150__(i, NumParts))
	{
		// End:0x6B
		if(__NFUN_130__(__NFUN_119__(VehicleParts[i], none), VehicleParts[i].bUpdating))
		{
			VehicleParts[i].Update(DeltaTime);
			bUpdating = true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	// End:0x93
	if(bUpdating)
	{
		// End:0x93
		if(__NFUN_154__(int(Physics), int(0)))
		{
			__NFUN_3970__(5);
		}
	}
	return;
}
