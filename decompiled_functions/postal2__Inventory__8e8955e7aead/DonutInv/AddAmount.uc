Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DonutInv.AddAmount'
function AddAmount()
{
	local int AddThis;

	super(P2PowerupInv).AddAmount(AddThis);
	// End:0xE6
	if(__NFUN_151__(AddThis, 0))
	{
		cur = DonutMeshes.Length;
		DonutMeshes.Insert(DonutMeshes.Length, AddThis);
		i = 0;
		J0x3A:

		// End:0x91 [Loop If]
		if(__NFUN_150__(i, AddThis))
		{
			// End:0x6F
			if(__NFUN_119__(NewMesh, none))
			{
				DonutMeshes[__NFUN_146__(cur, i)] = NewMesh;
				// [Explicit Continue]
				goto J0x87;
			}
			DonutMeshes[__NFUN_146__(cur, i)] = StaticMesh;
			J0x87:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3A;
		}
		cur = TaintedOnes.Length;
		TaintedOnes.Insert(TaintedOnes.Length, AddThis);
		i = 0;
		J0xB5:

		// End:0xE6 [Loop If]
		if(__NFUN_150__(i, AddThis))
		{
			TaintedOnes[__NFUN_146__(cur, i)] = IsTainted;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xB5;
		}
	}
	return;
}
