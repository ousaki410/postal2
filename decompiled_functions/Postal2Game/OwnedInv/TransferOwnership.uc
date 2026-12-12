Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.OwnedInv.TransferOwnership'
function TransferOwnership()
{
	local @NULL maker;

	bPaidFor = maker.bPaidFor;
	Price = maker.Price;
	LegalOwner = maker.LegalOwner;
	LegalOwnerTag = maker.LegalOwnerTag;
	// End:0x6E
	if(maker.bUseForErrands)
	{
		UseForErrands = 1;		
	}
	else
	{
		UseForErrands = 0;
	}
	return;
}
