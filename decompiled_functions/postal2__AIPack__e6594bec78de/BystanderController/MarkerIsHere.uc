Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.MarkerIsHere'
function MarkerIsHere()
{
	local Class bliphere;

	bUseSuper = true;
	// End:0x43
	if(__NFUN_129__(MyPawn.bIgnoresSenses))
	{
		// End:0x43
		if(__NFUN_114__(bliphere, Class'Postal2Game.GrossThingMarker'))
		{
			bUseSuper = false;
			WatchGrossThing(P2Pawn(CreatorPawn));
		}
	}
	// End:0x66
	if(bUseSuper)
	{
		super.MarkerIsHere(bliphere, CreatorPawn, OriginActor, blipLoc);
	}
	return;
}
