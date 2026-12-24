// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.ACPartInv.AddAmount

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

// obj decompile PLInventory.ACPartInv.ReduceAmount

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
