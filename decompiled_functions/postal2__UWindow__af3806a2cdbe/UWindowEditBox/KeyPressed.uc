Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.KeyPressed'
function KeyPressed()
{
	local int Key;

	// End:0x9E
	if(__NFUN_130__(bCanEdit, bKeyDown))
	{
		// End:0x9E
		if(__NFUN_129__(bControlDown))
		{
			// End:0x3C
			if(__NFUN_130__(bAllSelected, __NFUN_155__(Key, 27)))
			{
				Clear();
			}
			bAllSelected = false;
			// End:0x77
			if(bNumericOnly)
			{
				// End:0x74
				if(__NFUN_130__(__NFUN_153__(Key, 48), __NFUN_152__(Key, 57)))
				{
					Insert(byte(Key));
				}				
			}
			else
			{
				// End:0x9E
				if(__NFUN_130__(__NFUN_153__(Key, 32), __NFUN_150__(Key, 128)))
				{
					Insert(byte(Key));
				}
			}
		}
	}
	return;
}
