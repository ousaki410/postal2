Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KrotchyController.TalkToPeople.HandleThisPerson'
function HandleThisPerson()
{
	local @NULL CheckA;

	// End:0x41
	if(__NFUN_119__(CheckA, none))
	{
		p2p = P2Player(CheckA.Controller);
		// End:0x41
		if(__NFUN_119__(p2p, none))
		{
			Focus = CheckA;
			__NFUN_113__('GreetDude');
		}
	}
	return;
}
