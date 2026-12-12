Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.FitTile'
function FitTile()
{
	local @NULL Canvas;

	// End:0x18
	if(__NFUN_180__(Scale, float(0)))
	{
		Scale = 1.0000000;
	}
	// End:0xAF
	if(__NFUN_132__(__NFUN_177__(float(Tile.USize), dx), __NFUN_177__(float(Tile.VSize), dy)))
	{
		// End:0x8F
		if(__NFUN_151__(Tile.USize, Tile.VSize))
		{
			UseScale = __NFUN_172__(dx, float(Tile.USize));			
		}
		else
		{
			UseScale = __NFUN_172__(dy, float(Tile.VSize));
		}		
	}
	else
	{
		// End:0x146
		if(__NFUN_130__(__NFUN_176__(float(Tile.USize), dx), __NFUN_176__(float(Tile.VSize), dy)))
		{
			// End:0x126
			if(__NFUN_151__(Tile.USize, Tile.VSize))
			{
				UseScale = __NFUN_172__(dx, float(Tile.USize));				
			}
			else
			{
				UseScale = __NFUN_172__(dy, float(Tile.VSize));
			}			
		}
		else
		{
			UseScale = 1.0000000;
		}
	}
	PosX = __NFUN_174__(X1, __NFUN_172__(__NFUN_175__(dx, __NFUN_171__(__NFUN_171__(float(Tile.USize), UseScale), Scale)), 2.0000000));
	PosY = __NFUN_174__(Y1, __NFUN_172__(__NFUN_175__(dy, __NFUN_171__(__NFUN_171__(float(Tile.VSize), UseScale), Scale)), 2.0000000));
	Canvas.SetPos(PosX, PosY);
	Canvas.__NFUN_466__(Tile, __NFUN_171__(__NFUN_171__(float(Tile.USize), UseScale), Scale), __NFUN_171__(__NFUN_171__(float(Tile.VSize), UseScale), Scale), 0.0000000, 0.0000000, float(Tile.USize), float(Tile.VSize));
	return;
}
