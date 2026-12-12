Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfo.DiscardPowerupVerify'
function DiscardPowerupVerify()
{
	local int checkamount;

	// End:0x7A
	if(__NFUN_119__(powerupcheck, none))
	{
		// End:0x61
		if(__NFUN_180__(powerupcheck.Amount, float(checkamount)))
		{
			// End:0x41
			if(powerupcheck.bThrowIndividually)
			{
				__NFUN_166__(checkamount);				
			}
			else
			{
				checkamount = 0;
			}
			powerupcheck.Amount = float(checkamount);			
		}
		else
		{
			checkamount = int(powerupcheck.Amount);
		}		
	}
	else
	{
		checkamount = 0;
	}
	return;
}
