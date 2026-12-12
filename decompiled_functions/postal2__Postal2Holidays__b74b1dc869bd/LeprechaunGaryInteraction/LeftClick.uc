Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInteraction.LeftClick'
function LeftClick()
{
	switch(HighlightedButton)
	{
		// End:0x1D
		case 0:
			LeprechaunInv.ElephantSizedDickWish();
			// End:0x64
			break;
		// End:0x33
		case 1:
			LeprechaunInv.HottestPersonWish();
			// End:0x64
			break;
		// End:0x4A
		case 2:
			LeprechaunInv.HotBitchesWish();
			// End:0x64
			break;
		// End:0x61
		case 3:
			LeprechaunInv.InfiniteWishesWish();
			// End:0x64
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x94
	if(__NFUN_132__(__NFUN_155__(HighlightedButton, -1), __NFUN_154__(HighlightedButton, __NFUN_147__(Buttons.Length, 1))))
	{
		ResumeGame();
		CloseMenu();
	}
	return;
}
