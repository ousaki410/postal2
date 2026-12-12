Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.WalkToTarget.Bump'
function Bump()
{
	local @NULL Other;

	// End:0xFA
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWZombie(Other), none), __NFUN_119__(AWZombieController(AWZombie(Other).Controller), none)), __NFUN_119__(AWZombieController(AWZombie(Other).Controller).Attacker, ZPawn)), __NFUN_119__(Attacker, Other)), CanWaitOnZombie(AWZombie(Other))), AWZombieController(AWZombie(Other).Controller).CanWaitOnZombie(ZPawn)))
	{
		// End:0xDB
		if(__NFUN_154__(__NFUN_167__(2), 0))
		{
			HandleWaitAndMove(self, AWZombieController(AWZombie(Other).Controller));			
		}
		else
		{
			HandleWaitAndMove(AWZombieController(AWZombie(Other).Controller), self);
		}
	}
	return;
}
