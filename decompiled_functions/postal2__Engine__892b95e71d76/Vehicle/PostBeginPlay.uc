Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Vehicle.PostBeginPlay'
function PostBeginPlay()
{
	local int i;

	super.PostBeginPlay();
	__NFUN_229__(Rotation, RotX, RotY, RotZ);
	i = 0;
	J0x23:

	// End:0x139 [Loop If]
	if(__NFUN_150__(i, 16))
	{
		// End:0x12C
		if(__NFUN_119__(PartClass[i], none))
		{
			VehicleParts[i] = __NFUN_278__(PartClass[i], self,, __NFUN_215__(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(PartOffset[i].X, RotX)), __NFUN_213__(PartOffset[i].Y, RotY)), __NFUN_213__(PartOffset[i].Z, RotZ)));
			// End:0xF8
			if(__NFUN_114__(VehicleParts[i], none))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("WARNING - ", string(PartClass[i])), " failed to spawn for "), string(self)));
			}
			VehicleParts[i].__NFUN_299__(Rotation);
			VehicleParts[i].__NFUN_298__(self);
			__NFUN_165__(NumParts);
			// [Explicit Continue]
			goto J0x12F;
		}
		// [Explicit Break]
		goto J0x139;
		J0x12F:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x23;
	}
	J0x139:

	return;
}
