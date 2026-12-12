Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.DiscardPowerupStart'
function DiscardPowerupStart()
{
	local int checkamount;

	// End:0x58
	if(__NFUN_130__(pawncheck.bPlayer, powerupcheck.bThrowIndividually))
	{
		checkamount = int(__NFUN_171__(0.1000000, powerupcheck.Amount));
		// End:0x55
		if(__NFUN_154__(checkamount, 0))
		{
			checkamount = 1;
		}		
	}
	else
	{
		checkamount = int(powerupcheck.Amount);
	}
	return;
}
