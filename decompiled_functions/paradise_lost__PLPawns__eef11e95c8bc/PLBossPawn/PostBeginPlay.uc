Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLBossPawn.PostBeginPlay'
simulated event PostBeginPlay()
{
	local float DiffMod;

	super(AWPerson).PostBeginPlay();
	DiffMod = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x73
	if(__NFUN_176__(DiffMod, float(0)))
	{
		UseMul = __NFUN_174__(1.0000000, __NFUN_172__(DiffMod, 10.0000000));
		__NFUN_182__(HealthMax, UseMul);
		__NFUN_159__(Health, UseMul);
		__NFUN_182__(DamageMult, UseMul);
	}
	return;
}
