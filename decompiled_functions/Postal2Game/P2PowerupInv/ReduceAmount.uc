Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.ReduceAmount'
function ReduceAmount()
{
	local int UseAmount;

	__NFUN_185__(Amount, float(UseAmount));
	// End:0x2E
	if(__NFUN_130__(__NFUN_178__(Amount, float(0)), __NFUN_129__(bNoUsedUp)))
	{
		UsedUp();
	}
	return;
}
