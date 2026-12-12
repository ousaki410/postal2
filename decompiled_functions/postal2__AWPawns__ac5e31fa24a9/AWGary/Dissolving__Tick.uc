Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWGary.Dissolving.Tick'
function Tick()
{
	local float DeltaTime;

	newd = DrawScale3D;
	__NFUN_185__(newd.Z, __NFUN_171__(DeltaTime, DissolveRate));
	__NFUN_185__(newd.X, __NFUN_171__(__NFUN_171__(DeltaTime, DissolveRate), 0.5000000));
	__NFUN_185__(newd.Y, __NFUN_171__(__NFUN_171__(DeltaTime, DissolveRate), 0.5000000));
	// End:0x85
	if(__NFUN_176__(newd.Z, MinDissolveSize))
	{
		newd.Z = MinDissolveSize;
	}
	SetDrawScale3D(newd);
	return;
}
