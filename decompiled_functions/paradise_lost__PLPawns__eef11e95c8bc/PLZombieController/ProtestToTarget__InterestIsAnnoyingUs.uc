Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.ProtestToTarget.InterestIsAnnoyingUs'
function InterestIsAnnoyingUs()
{
	local @NULL Other;

	// End:0x43
	if(__NFUN_114__(InterestActor, none))
	{
		InterestActor = Other;
		Focus = Other;
		ZPawn.SetMood(4, 1.0000000);
		__NFUN_113__('ProtestToTarget', 'Annoyed');
	}
	return;
}
