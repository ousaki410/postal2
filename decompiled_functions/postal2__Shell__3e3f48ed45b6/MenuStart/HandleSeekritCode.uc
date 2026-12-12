Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.HandleSeekritCode'
function HandleSeekritCode()
{
	local int KeyIn;

	// End:0x27A
	if(__NFUN_130__(SeekritCodeAllowed(), __NFUN_150__(KodeEntered, SeekritKode.Length)))
	{
		// End:0x80
		if(__NFUN_132__(__NFUN_154__(KodeEntered, 0), __NFUN_154__(KodeEntered, 1)))
		{
			// End:0x80
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(KeyIn)), "MenuUpButton")), "1"))
			{
				bAccepted = true;
			}
		}
		// End:0xE9
		if(__NFUN_132__(__NFUN_154__(KodeEntered, 2), __NFUN_154__(KodeEntered, 3)))
		{
			// End:0xE9
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(KeyIn)), "MenuDownButton")), "1"))
			{
				bAccepted = true;
			}
		}
		// End:0x152
		if(__NFUN_132__(__NFUN_154__(KodeEntered, 4), __NFUN_154__(KodeEntered, 6)))
		{
			// End:0x152
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(KeyIn)), "MenuLeftButton")), "1"))
			{
				bAccepted = true;
			}
		}
		// End:0x1BC
		if(__NFUN_132__(__NFUN_154__(KodeEntered, 5), __NFUN_154__(KodeEntered, 7)))
		{
			// End:0x1BC
			if(__NFUN_122__(Root.GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("ISKEYBIND", string(KeyIn)), "MenuRightButton")), "1"))
			{
				bAccepted = true;
			}
		}
		// End:0x23C
		if(bAccepted)
		{
			__NFUN_165__(KodeEntered);
			// End:0x20F
			if(__NFUN_153__(KodeEntered, SeekritKode.Length))
			{
				// End:0x206
				if(__NFUN_119__(KodeAccepted, none))
				{
					ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, KodeAccepted, 1.0000000);
				}
				SeekritKodeEntered();				
			}
			else
			{
				// End:0x239
				if(__NFUN_119__(KeyAccepted, none))
				{
					ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, KeyAccepted, 1.0000000);
				}
			}			
		}
		else
		{
			// End:0x273
			if(__NFUN_130__(__NFUN_151__(KodeEntered, 0), __NFUN_119__(KodeWrong, none)))
			{
				ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, KodeWrong, 1.0000000);
			}
			KodeEntered = 0;
		}
	}
	return;
}
