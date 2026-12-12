Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.HandleWaitAndMove'
static function HandleWaitAndMove()
{
	local @NULL waitguy;

	// End:0x25
	if(waitguy.__NFUN_281__('LegMotionToTarget'))
	{
		waitguy.bPreserveMotionValues = true;
	}
	// End:0x50
	if(__NFUN_119__(waitguy.Attacker, none))
	{
		waitguy.SetNextState('AttackTarget');		
	}
	else
	{
		waitguy.SetNextState('Thinking');
	}
	waitguy.__NFUN_113__('WaitOnZombie');
	moveguy.WaitingZombie = waitguy.ZPawn;
	return;
}
