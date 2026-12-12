Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.ShouldAbandonEnemy'
function ShouldAbandonEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return true;
	}
	// End:0x1A
	if(__NFUN_114__(PostalDude, none))
	{
		return false;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, PostalDude.Location)), EnemyAbandonRadius);
	return;
}
