Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.SetAmount'
function SetAmount()
{
	local int SetThis;

	Amount = float(SetThis);
	// End:0x38
	if(__NFUN_130__(__NFUN_177__(Amount, float(MaxAmount)), __NFUN_151__(MaxAmount, 0)))
	{
		Amount = float(MaxAmount);
	}
	return;
}
