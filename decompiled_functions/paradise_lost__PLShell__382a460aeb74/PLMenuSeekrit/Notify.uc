Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuSeekrit.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x70
		case 1:
			switch(C)
			{
				// End:0x6A
				case ExpertCheckbox:
					// End:0x45
					if(__NFUN_119__(EnhancedCheckbox, none))
					{
						EnhancedCheckbox.bDisabled = ExpertCheckbox.GetValue();
					}
					// End:0x67
					if(EnhancedCheckbox.bDisabled)
					{
						EnhancedCheckbox.SetValue(false);
					}
					// End:0x6D
					break;
				// End:0xFFFF
				default:
					break;
			}
			goto J0x93;
		// End:0x90
		case 2:
			switch(C)
			{
				// End:0x8D
				case StartWorkshop:
					ApplyCustomDifficultySettings();
					// End:0x90
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			J0x93:

			super.Notify(C, E);
			return;
			break;
	}
}
