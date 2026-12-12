Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.InteractionMaster.SetFocusTo'
event SetFocusTo()
{
	local @NULL Inter;

	// End:0x22
	if(__NFUN_119__(ViewportOwner, none))
	{
		InteractionArray = ViewportOwner.LocalInteractions;		
	}
	else
	{
		InteractionArray = GlobalInteractions;
	}
	// End:0x6A
	if(__NFUN_154__(InteractionArray.Length, 0))
	{
		__NFUN_231__("Attempt to SetFocus on an empty Array.", 'IMaster');
		return;
	}
	iIndex = -1;
	i = 0;
	J0x7C:

	// End:0xB9 [Loop If]
	if(__NFUN_150__(i, InteractionArray.Length))
	{
		// End:0xAF
		if(__NFUN_114__(InteractionArray[i], Inter))
		{
			iIndex = i;
			// [Explicit Break]
			goto J0xB9;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x7C;
	}
	J0xB9:

	// End:0x104
	if(__NFUN_150__(iIndex, 0))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Interaction ", string(Inter)), " is not in "), string(ViewportOwner)), "."), 'IMaster');
		return;		
	}
	else
	{
		// End:0x111
		if(__NFUN_154__(iIndex, 0))
		{
			return;
		}
	}
	temp = InteractionArray[iIndex];
	i = 0;
	J0x129:

	// End:0x15C [Loop If]
	if(__NFUN_150__(i, iIndex))
	{
		InteractionArray[__NFUN_146__(i, 1)] = InteractionArray[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x129;
	}
	InteractionArray[0] = temp;
	InteractionArray[0].bActive = true;
	InteractionArray[0].bVisible = true;
	// End:0x1B1
	if(__NFUN_119__(ViewportOwner, none))
	{
		ViewportOwner.LocalInteractions = InteractionArray;		
	}
	else
	{
		GlobalInteractions = InteractionArray;
	}
	return;
}
