Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.ScrollRow'
function ScrollRow()
{
	local int Row;

	OldValue = SelectOffset[Row];
	__NFUN_161__(SelectOffset[Row], offset);
	// End:0x44
	if(__NFUN_150__(SelectOffset[Row], 0))
	{
		SelectOffset[Row] = 0;		
	}
	else
	{
		// End:0x84
		if(__NFUN_151__(SelectOffset[Row], __NFUN_147__(ItemCount[Row], IconsPerRow)))
		{
			SelectOffset[Row] = __NFUN_147__(ItemCount[Row], IconsPerRow);
		}
	}
	// End:0xA9
	if(__NFUN_150__(__NFUN_147__(ItemCount[Row], IconsPerRow), 0))
	{
		SelectOffset[Row] = 0;
	}
	// End:0xD0
	if(__NFUN_155__(OldValue, SelectOffset[Row]))
	{
		GetSoundActor().__NFUN_264__(GoodClickSound);
	}
	RefreshArrows();
	bUpdateMouseSelection = true;
	return;
}
