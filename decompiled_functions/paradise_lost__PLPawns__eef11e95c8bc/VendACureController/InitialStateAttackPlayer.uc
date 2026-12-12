Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.InitialStateAttackPlayer'
function InitialStateAttackPlayer()
{
	// End:0x0D
	if(__NFUN_114__(VendACure, none))
	{
		return;
	}
	VendACure.bPlayerIsFriend = false;
	VendACure.bPlayerIsEnemy = true;
	Enemy = GetPlayer();
	// End:0x4F
	if(__NFUN_119__(Enemy, none))
	{
		GotoAttackState();		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}
