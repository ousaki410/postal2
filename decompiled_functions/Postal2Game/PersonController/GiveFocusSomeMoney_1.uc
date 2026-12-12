Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DealWithDonation.GiveFocusSomeMoney'
function GiveFocusSomeMoney()
{
	local @NULL p2p;

	CheckP = Pawn(Focus);
	// End:0xA0
	if(__NFUN_119__(CheckP, none))
	{
		p2p = P2Player(CheckP.Controller);
		// End:0xA0
		if(__NFUN_119__(p2p, none))
		{
			// End:0x57
			if(__NFUN_178__(MoneyToGive, float(0)))
			{
				MoneyToGive = 1.0000000;
			}
			MyPawn.PlayTalkingGesture(1.0000000);
			p2p.InterestPawn = MyPawn;
			p2p.GrabMoneyPutInCan(int(MoneyToGive));
			DonatedBotherCount = -1;
		}
	}
	return;
}
