Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSButtonInfo.LoadIcons'
function LoadIcons()
{
	local int UseJT;

	// End:0x43
	if(bTestLoad)
	{
		__NFUN_231__(__NFUN_168__(string(self), "======================== LOADING ALL BUTTON ICONS"));
	}
	i = 0;
	J0x4A:

	// End:0x70 [Loop If]
	if(__NFUN_150__(i, 256))
	{
		ButtonIcons[i] = none;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4A;
	}
	i = 0;
	J0x77:

	// End:0x18F [Loop If]
	if(__NFUN_150__(i, JoyIcons.Length))
	{
		// End:0x185
		if(__NFUN_130__(__NFUN_154__(int(JoyIcons[i].Type), int(0)), __NFUN_123__(JoyIcons[i].Icon, "")))
		{
			ButtonIcons[int(JoyIcons[i].Key)] = Texture(DynamicLoadObject(JoyIcons[i].Icon, Class'Engine.Texture'));
			// End:0x14D
			if(__NFUN_130__(bTestLoad, __NFUN_114__(ButtonIcons[int(JoyIcons[i].Key)], none)))
			{
				__NFUN_232__(__NFUN_168__("FAILED to load texture:", JoyIcons[i].Icon));
				// [Explicit Continue]
				goto J0x185;
			}
			// End:0x185
			if(bTestLoad)
			{
				__NFUN_231__(__NFUN_168__("Loaded texture ", string(ButtonIcons[int(JoyIcons[i].Key)])));
			}
		}
		J0x185:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x77;
	}
	// End:0x2BA
	if(__NFUN_155__(UseJT, 0))
	{
		i = 0;
		J0x1A1:

		// End:0x2BA [Loop If]
		if(__NFUN_150__(i, JoyIcons.Length))
		{
			// End:0x2B0
			if(__NFUN_130__(__NFUN_154__(int(JoyIcons[i].Type), UseJT), __NFUN_123__(JoyIcons[i].Icon, "")))
			{
				ButtonIcons[int(JoyIcons[i].Key)] = Texture(DynamicLoadObject(JoyIcons[i].Icon, Class'Engine.Texture'));
				// End:0x278
				if(__NFUN_130__(bTestLoad, __NFUN_114__(ButtonIcons[int(JoyIcons[i].Key)], none)))
				{
					__NFUN_232__(__NFUN_168__("FAILED to load texture:", JoyIcons[i].Icon));
					// [Explicit Continue]
					goto J0x2B0;
				}
				// End:0x2B0
				if(bTestLoad)
				{
					__NFUN_231__(__NFUN_168__("Loaded texture ", string(ButtonIcons[int(JoyIcons[i].Key)])));
				}
			}
			J0x2B0:

			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1A1;
		}
	}
	// End:0x2FC
	if(bTestLoad)
	{
		__NFUN_231__(__NFUN_168__(string(self), "======================== LOADED ALL BUTTON ICONS"));
	}
	return;
}
