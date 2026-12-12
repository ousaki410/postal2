Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.KeyDown'
function KeyDown()
{
	local int Key;

	switch(Key)
	{
		// End:0x15
		case 116:
			Refresh();
			// End:0xB6
			break;
		// End:0x4E
		case 38:
			SelectRow(__NFUN_251__(__NFUN_147__(GetSelectedRow(), 1), 0, __NFUN_147__(Count, 1)));
			VertSB.Show(float(GetSelectedRow()));
			// End:0xB6
			break;
		// End:0x87
		case 40:
			SelectRow(__NFUN_251__(__NFUN_146__(GetSelectedRow(), 1), 0, __NFUN_147__(Count, 1)));
			VertSB.Show(float(GetSelectedRow()));
			// End:0xB6
			break;
		// End:0x9B
		case 13:
			DoubleClickRow(GetSelectedRow());
			// End:0xB6
			break;
		// End:0xFFFF
		default:
			super(UWindowGrid).KeyDown(Key, X, Y);
			// End:0xB6
			break;
			break;
	}
	return;
}
