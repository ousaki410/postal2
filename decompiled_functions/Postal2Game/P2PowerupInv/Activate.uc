Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.Activate'
function Activate()
{
	local @NULL thispawn;

	thispawn = P2Pawn(Owner);
	CheckP = P2Player(thispawn.Controller);
	// End:0xA1
	if(__NFUN_119__(CheckP.InterestPawn, none))
	{
		personc = PersonController(CheckP.InterestPawn.Controller);
		// End:0xA1
		if(__NFUN_119__(personc, none))
		{
			// End:0xA1
			if(personc.AcceptItem(thispawn, self, AmountTaken, Amount))
			{
				ReduceAmount(int(AmountTaken));
				bSold = true;
			}
		}
	}
	// End:0xBE
	if(__NFUN_130__(__NFUN_129__(bSold), bActivatable))
	{
		__NFUN_113__('Activated');
	}
	return;
}
