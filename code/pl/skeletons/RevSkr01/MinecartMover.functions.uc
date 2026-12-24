// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/RevSkr01.u

// obj decompile RevSkr01.MinecartMover.Tick

function Tick()
{
	local float DeltaTime;

	i = 0;
	J0x07:

	// End:0xAB [Loop If]
	if(__NFUN_150__(i, Riders.Length))
	{
		BindOffset = __NFUN_251__(i, 0, __NFUN_147__(RiderBindOffsets.Length, 1));
		BindLocation = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, RiderBindOffsets[BindOffset]));
		Riders[i].__NFUN_267__(BindLocation);
		Riders[i].__NFUN_298__(self);
		// End:0xA1
		if(fixPhys)
		{
			Riders[i].__NFUN_3970__(0);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
