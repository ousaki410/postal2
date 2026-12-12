Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.CheckToDonate.UnhookFocus'
function UnhookFocus()
{
	local bool bLostInterest;

	CheckP = Pawn(Focus);
	// End:0x67
	if(__NFUN_119__(CheckP, none))
	{
		p2p = P2Player(CheckP.Controller);
		// End:0x67
		if(__NFUN_119__(p2p, none))
		{
			// End:0x57
			if(bLostInterest)
			{
				p2p.LostDonation();
			}
			p2p.InterestPawn = none;
		}
	}
	// End:0x86
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	return;
}
