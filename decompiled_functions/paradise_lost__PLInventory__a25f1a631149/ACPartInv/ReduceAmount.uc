Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.ACPartInv.ReduceAmount'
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
	super(P2PowerupInv).ReduceAmount(UseAmount, NewSkin, NewMesh, IsTainted, bNoUsedUp);
	return;
}
