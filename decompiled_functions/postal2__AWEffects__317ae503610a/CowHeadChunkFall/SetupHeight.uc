Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.CowHeadChunkFall.SetupHeight'
function SetupHeight()
{
	local bool ReturnValue;

	checkpoint = Location;
	__NFUN_184__(checkpoint.Z, float(630));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Location);
	// End:0x51
	if(__NFUN_114__(HitActor, none))
	{
		HitLocation = checkpoint;
	}
	__NFUN_185__(HitLocation.Z, float(30));
	offz = __NFUN_175__(HitLocation.Z, Location.Z);
	// End:0xB5
	if(__NFUN_177__(offz, float(200)))
	{
		// End:0xB3
		if(__NFUN_151__(Emitters.Length, 0))
		{
			__NFUN_184__(Emitters[0].StartLocationOffset.Z, offz);
		}
		return true;
	}
	return false;
	return;
}
