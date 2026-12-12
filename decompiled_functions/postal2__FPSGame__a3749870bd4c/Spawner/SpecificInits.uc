Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.Spawner.SpecificInits'
function SpecificInits()
{
	local @NULL Spawned;

	// End:0x3E
	if(__NFUN_119__(FPSPawn(Spawned), none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Use a pawn spawner instead "), string(Spawned)));
	}
	// End:0x6E
	if(__NFUN_119__(UseStaticMesh, none))
	{
		Spawned.SetStaticMesh(UseStaticMesh);
		Spawned.SetDrawType(8);
	}
	kat = KActor(Spawned);
	// End:0x98
	if(__NFUN_119__(kat, none))
	{
		kat.KWake();
	}
	return;
}
