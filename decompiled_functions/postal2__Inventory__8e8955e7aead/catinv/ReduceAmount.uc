Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.catinv.ReduceAmount'
function ReduceAmount()
{
	local int UseAmount;

	// End:0x4A
	if(__NFUN_151__(UseAmount, 1))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ReduceAmount can't drop more than one thing at a time"));
	}
	NewSkin = Texture(UniqueSkins[__NFUN_147__(UniqueSkins.Length, 1)]);
	// End:0x81
	if(__NFUN_114__(NewSkin, none))
	{
		NewSkin = Texture(Skins[0]);
	}
	IsTainted = bWasCrazy[__NFUN_147__(bWasCrazy.Length, 1)];
	UniqueSkins.Remove(__NFUN_147__(UniqueSkins.Length, UseAmount), UseAmount);
	bWasCrazy.Remove(__NFUN_147__(bWasCrazy.Length, UseAmount), UseAmount);
	super.ReduceAmount(UseAmount, NewSkin, NewMesh, IsTainted, bNoUsedUp);
	return;
}
