Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.SmokePuddlePuff.SetBurstSize'
function SetBurstSize()
{
	local int usenum;

	usenum = __NFUN_146__(__NFUN_167__(Emitters[0].MaxParticles), Emitters[0].MaxParticles);
	usenum = P2GameInfo(Level.Game).ModifyBySmokeDetail(usenum);
	// End:0x1D9
	if(__NFUN_155__(usenum, 0))
	{
		SuperSpriteEmitter(Emitters[0]).SetMaxParticles(usenum);
		Emitters[0].InitialParticlesPerSecond = __NFUN_171__(float(Emitters[0].MaxParticles), 2.0000000);
		Emitters[0].StartLocationRange.X.Max = __NFUN_171__(2.0000000, float(usenum));
		Emitters[0].StartLocationRange.X.Min = __NFUN_169__(Emitters[0].StartLocationRange.X.Max);
		Emitters[0].StartLocationRange.Y.Max = Emitters[0].StartLocationRange.X.Max;
		Emitters[0].StartLocationRange.Y.Min = Emitters[0].StartLocationRange.X.Min;
		Emitters[0].StartLocationRange.Z.Max = Emitters[0].StartLocationRange.X.Max;
		Emitters[0].StartLocationRange.Z.Min = Emitters[0].StartLocationRange.X.Min;		
	}
	else
	{
		Emitters[0].Disabled = true;
	}
	return;
}
