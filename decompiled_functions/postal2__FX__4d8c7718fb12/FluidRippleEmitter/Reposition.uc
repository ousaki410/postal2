Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidRippleEmitter.Reposition'
function Reposition()
{
	local @NULL newpoint;

	offset = __NFUN_216__(newpoint, Location);
	offset.Z = 5.0000000;
	i = 0;
	J0x29:

	// End:0xA7 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		SuperSpriteEmitter(Emitters[i]).AllowParticleSpawn = true;
		Emitters[i].RespawnDeadParticles = true;
		Emitters[i].Disabled = false;
		Emitters[i].StartLocationOffset = offset;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x29;
	}
	__NFUN_280__(0.5000000, false);
	LifeSpan = 4.0000000;
	return;
}
