Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugVideoClient.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x4B
		case 1:
			switch(C)
			{
				// End:0x34
				case ResolutionCombo:
					SettingsChanged();
					// End:0x48
					break;
				// End:0x45
				case BrightnessSlider:
					BrightnessChanged();
					// End:0x48
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x4E
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
