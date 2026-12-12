Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCPageBase.Notify'
function Notify()
{
	local @NULL C;

	super(UWindowDialogClientWindow).Notify(C, E);
	switch(E)
	{
		// End:0x58
		case 7:
			switch(C)
			{
				// End:0x52
				case EditControl:
					ProcessInput(EditControl.GetValue());
					EditControl.Clear();
					// End:0x55
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xCF
			break;
		// End:0x92
		case 14:
			switch(C)
			{
				// End:0x8C
				case EditControl:
					TextArea.VertSB.Scroll(-1.0000000);
					// End:0x8F
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xCF
			break;
		// End:0xCC
		case 15:
			switch(C)
			{
				// End:0xC6
				case EditControl:
					TextArea.VertSB.Scroll(1.0000000);
					// End:0xC9
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xCF
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
