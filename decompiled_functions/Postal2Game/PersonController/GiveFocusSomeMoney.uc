Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DealWithPhoto.GiveFocusSomeMoney'
function GiveFocusSomeMoney()
{
	local @NULL p2p;

	CheckP = Pawn(Focus);
	// End:0x59
	if(__NFUN_119__(CheckP, none))
	{
		PhotoBothered = 1;
		// End:0x59
		if(__NFUN_119__(P2Player(CheckP.Controller), none))
		{
			P2Player(CheckP.Controller).GrabMoneyPutInCan(1);
		}
	}
	return;
}
