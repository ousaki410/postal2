Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.RainRocksFromCeiling'
function RainRocksFromCeiling()
{
	local int i;

	NumChunks = int(__NFUN_174__(float(__NFUN_167__(int(__NFUN_175__(GroundPoundProjectileCount.Max, GroundPoundProjectileCount.Min)))), GroundPoundProjectileCount.Min));
	i = 0;
	J0x37:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, NumChunks))
	{
		RandV = __NFUN_252__();
		RandV.Z = 0.0000000;
		SpawnPoint = __NFUN_215__(Origin, __NFUN_212__(RandV, GroundPoundProjectileRadius));
		// End:0x96
		if(__NFUN_154__(i, 0))
		{
			SpawnPoint = Dude.Location;
		}
		SpawnPoint.Z = __NFUN_174__(GROUNDPOUND_CEILING_Z, __NFUN_171__(__NFUN_195__(), float(1000)));
		rock = __NFUN_278__(GroundPoundProjectileClass, Pawn,, SpawnPoint);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x37;
	}
	return;
}
