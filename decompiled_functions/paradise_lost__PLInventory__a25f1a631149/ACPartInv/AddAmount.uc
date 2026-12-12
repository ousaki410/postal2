Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.ACPartInv.AddAmount'
function AddAmount()
{
	local int AddThis;

	super(P2PowerupInv).AddAmount(AddThis);
	// End:0x91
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
	}
	return;
}
