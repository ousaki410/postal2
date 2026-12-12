Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLFormationManager.HasLineOfSightToTarget'
function HasLineOfSightToTarget()
{
	local @NULL Position;

	// End:0x37
	if(__NFUN_119__(Anchor.FormationTarget, none))
	{
		return __NFUN_548__(Anchor.FormationTarget.Location, Position);		
	}
	else
	{
		return false;
	}
	return;
}
