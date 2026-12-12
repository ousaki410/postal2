Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuSeekrit.Notify'
function Notify()
{
	local @NULL C;

	bDoSuper = true;
	switch(E)
	{
		// End:0x73
		case 1:
			switch(C)
			{
				// End:0x6D
				case ExpertCheckbox:
					// End:0x49
					if(ExpertCheckbox.GetValue())
					{
						VeteranCheckbox.bDisabled = false;						
					}
					else
					{
						VeteranCheckbox.bDisabled = true;
						VeteranCheckbox.SetValue(false);
					}
					// End:0x70
					break;
				// End:0xFFFF
				default:
					break;
			}
			goto J0xF0;
		// End:0xED
		case 2:
			switch(C)
			{
				// End:0x9D
				case StartMF:
					GotoStartMenu(Class'Shell.MenuStart_P2');
					bDoSuper = false;
					// End:0xED
					break;
				// End:0xBB
				case StartWeekend:
					GotoStartMenu(Class'Shell.MenuStart_AW');
					bDoSuper = false;
					// End:0xED
					break;
				// End:0xD9
				case StartAW7:
					GotoStartMenu(Class'Shell.MenuStart_AWP');
					bDoSuper = false;
					// End:0xED
					break;
				// End:0xEA
				case StartWorkshop:
					ApplyCustomDifficultySettings();
					// End:0xED
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			J0xF0:

			// End:0x109
			if(bDoSuper)
			{
				super.Notify(C, E);
			}
			return;
			break;
	}
}
