Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.StolenPoint.CheckHitter'
function CheckHitter()
{
	local @NULL Other;

	p2p = P2Pawn(Other);
	// End:0xA6
	if(__NFUN_119__(p2p, none))
	{
		// End:0x3F
		if(__NFUN_119__(LegalOwner, none))
		{
			personc = PersonController(LegalOwner.Controller);
		}
		// End:0xA3
		if(__NFUN_119__(personc, none))
		{
			Inv = personc.HasYourProduct(p2p, LegalOwner);
			// End:0xA3
			if(__NFUN_119__(Inv, none))
			{
				personc.PersonStoleSomething(p2p, OwnedInv(Inv));
				TriggerEvent(Event, self, p2p);
			}
		}		
	}
	else
	{
		ownedp = OwnedPickup(Other);
		// End:0x115
		if(__NFUN_119__(ownedp, none))
		{
			// End:0xE5
			if(__NFUN_119__(LegalOwner, none))
			{
				personc = PersonController(LegalOwner.Controller);
			}
			// End:0x115
			if(__NFUN_119__(personc, none))
			{
				__NFUN_231__("someone threw a pickup outside!!!");
			}
		}
	}
	return;
}
