Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.RWSController.InvestigateDesiredThing.ExamineFirst'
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
