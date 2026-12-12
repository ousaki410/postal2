Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SetAttacker'
function SetAttacker()
{
	local @NULL NewAttacker;

	// End:0x58
	if(__NFUN_119__(Attacker, NewAttacker))
	{
		// End:0x25
		if(__NFUN_119__(Attacker, none))
		{
			OldAttacker = Attacker;
		}
		Attacker = NewAttacker;
		// End:0x58
		if(__NFUN_119__(Attacker, none))
		{
			// End:0x58
			if(Attacker.bPlayer)
			{
				PlayerAttackedMe = Attacker;
			}
		}
	}
	return;
}
