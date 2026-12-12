Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.catinv.AddAmount'
function AddAmount()
{
	local int AddThis;

	super.AddAmount(AddThis);
	// End:0x187
	if(__NFUN_151__(AddThis, 0))
	{
		cur = UniqueSkins.Length;
		UniqueSkins.Insert(UniqueSkins.Length, AddThis);
		i = 0;
		J0x3A:

		// End:0x93 [Loop If]
		if(__NFUN_150__(i, AddThis))
		{
			// End:0x6F
			if(__NFUN_119__(NewSkin, none))
			{
				UniqueSkins[__NFUN_146__(cur, i)] = NewSkin;
				// [Explicit Continue]
				goto J0x89;
			}
			UniqueSkins[__NFUN_146__(cur, i)] = Skins[0];
			J0x89:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3A;
		}
		cur = bWasCrazy.Length;
		bWasCrazy.Insert(bWasCrazy.Length, AddThis);
		i = 0;
		J0xB7:

		// End:0xE8 [Loop If]
		if(__NFUN_150__(i, AddThis))
		{
			bWasCrazy[__NFUN_146__(cur, i)] = IsTainted;
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xB7;
		}
		// End:0x187
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Owner, none), __NFUN_119__(Pawn(Owner), none)), __NFUN_119__(PlayerController(Pawn(Owner).Controller), none)))
		{
			// End:0x187
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Pawn(Owner).Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Pawn(Owner).Controller), 'CatHoarder');
			}
		}
	}
	return;
}
