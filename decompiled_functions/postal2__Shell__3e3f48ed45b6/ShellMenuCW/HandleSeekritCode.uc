Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.HandleSeekritCode'
function HandleSeekritCode()
{
	local int KeyIn;

	// End:0xE7
	if(__NFUN_130__(SeekritCodeAllowed(), __NFUN_150__(KodeEntered, SeekritKode.Length)))
	{
		// End:0xA9
		if(__NFUN_154__(KeyIn, int(SeekritKode[KodeEntered])))
		{
			__NFUN_165__(KodeEntered);
			// End:0x7C
			if(__NFUN_153__(KodeEntered, SeekritKode.Length))
			{
				// End:0x73
				if(__NFUN_119__(KodeAccepted, none))
				{
					ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, KodeAccepted, 1.0000000);
				}
				SeekritKodeEntered();				
			}
			else
			{
				// End:0xA6
				if(__NFUN_119__(KeyAccepted, none))
				{
					ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, KeyAccepted, 1.0000000);
				}
			}			
		}
		else
		{
			// End:0xE0
			if(__NFUN_130__(__NFUN_151__(KodeEntered, 0), __NFUN_119__(KodeWrong, none)))
			{
				ShellLookAndFeel(LookAndFeel).PlayThisLocalSound(self, KodeWrong, 1.0000000);
			}
			KodeEntered = 0;
		}
	}
	return;
}
