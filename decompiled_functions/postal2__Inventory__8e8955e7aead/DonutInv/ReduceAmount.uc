Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DonutInv.ReduceAmount'
function ReduceAmount()
{
	local int UseAmount;

	// End:0x4A
	if(__NFUN_151__(UseAmount, 1))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ReduceAmount can't drop more than one thing at a time"));
	}
	NewMesh = DonutMeshes[__NFUN_147__(DonutMeshes.Length, 1)];
	// End:0x75
	if(__NFUN_114__(NewMesh, none))
	{
		NewMesh = StaticMesh;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " removing "), string(NewMesh)), " length "), string(DonutMeshes.Length)));
	DonutMeshes.Remove(__NFUN_147__(DonutMeshes.Length, 1), 1);
	// End:0xE8
	if(__NFUN_151__(TaintedOnes.Length, 0))
	{
		IsTainted = TaintedOnes[__NFUN_147__(TaintedOnes.Length, 1)];
		TaintedOnes.Remove(__NFUN_147__(TaintedOnes.Length, 1), 1);
	}
	super(P2PowerupInv).ReduceAmount(UseAmount, NewSkin, NewMesh, IsTainted, bNoUsedUp);
	return;
}
