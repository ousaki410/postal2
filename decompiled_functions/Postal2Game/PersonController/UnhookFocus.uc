Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.CheckToDonate.UnhookFocus'
function UnhookFocus()
{
	local bool bLostInterest;

	CheckP = Pawn(Focus);
	// End:0x74
	if(__NFUN_119__(CheckP, none))
	{
		p2p = P2Player(CheckP.Controller);
		// End:0x74
		if(__NFUN_119__(p2p, none))
		{
			// End:0x64
			if(__NFUN_130__(bLostInterest, __NFUN_151__(DonatedBotherCount, 0)))
			{
				p2p.LostDonation();
			}
			p2p.InterestPawn = none;
		}
	}
	// End:0x93
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	return;
}
