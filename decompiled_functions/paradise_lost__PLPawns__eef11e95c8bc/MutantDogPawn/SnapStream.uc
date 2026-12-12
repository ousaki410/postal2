Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantDogPawn.SnapStream'
function SnapStream()
{
	local @NULL StartPos;

	checkcoords = GetBoneCoords('Bip01 pelvis');
	UrinePourFeeder(UrineStream).__NFUN_267__(checkcoords.Origin);
	UrinePourFeeder(UrineStream).SetDir(checkcoords.Origin, checkcoords.XAxis);
	return;
}
