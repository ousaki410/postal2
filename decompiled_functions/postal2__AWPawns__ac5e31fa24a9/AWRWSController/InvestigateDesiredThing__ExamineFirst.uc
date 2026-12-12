Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWRWSController.InvestigateDesiredThing.ExamineFirst'
function ExamineFirst()
{
	local @NULL ppick;

	// End:0x6A
	if(__NFUN_130__(__NFUN_119__(Pickup(Focus), none), __NFUN_129__(Focus.bDeleteMe)))
	{
		ppick = P2PowerupPickup(Focus);
		// End:0x6A
		if(__NFUN_119__(ppick, none))
		{
			// End:0x6A
			if(__NFUN_154__(ppick.Tainted, 1))
			{
				BadPickup = ppick;
				__NFUN_113__(__NFUN_284__(), 'KickTainted');
			}
		}
	}
	return;
}
