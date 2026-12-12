Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchInhaleEmitter.DieOut.BeginState'
event BeginState()
{
	local int i;

	__NFUN_280__(0.0000000, false);
	i = 0;
	J0x10:

	// End:0x5B [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].ParticlesPerSecond = 0.0000000;
		Emitters[i].RespawnDeadParticles = false;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x10;
	}
	AutoDestroy = true;
	return;
}
