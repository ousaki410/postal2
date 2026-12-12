Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.FlailRelease.Tick'
event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x86
	if(__NFUN_119__(FlailVictim, none))
	{
		MouthRotation = __NFUN_316__(GetMouthRotation(), FlailRotationOffset);
		MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(MouthRotation, FlailLocationOffset));
		OldFlailLoc = NewFlailLoc;
		NewFlailLoc = MouthLocation;
		FlailVictim.__NFUN_3970__(0);
		FlailVictim.__NFUN_267__(MouthLocation);
	}
	return;
}
