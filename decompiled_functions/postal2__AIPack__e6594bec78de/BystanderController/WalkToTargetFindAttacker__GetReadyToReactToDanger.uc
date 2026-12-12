Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.WalkToTargetFindAttacker.GetReadyToReactToDanger'
function GetReadyToReactToDanger()
{
	local Class dangerhere;

	// End:0x2E
	if(__NFUN_132__(__NFUN_114__(CreatorPawn, Attacker), __NFUN_114__(CreatorPawn, InterestPawn)))
	{
		FoundHim(CreatorPawn);		
	}
	else
	{
		global.GetReadyToReactToDanger(dangerhere, CreatorPawn, OriginActor, blipLoc, StateChange);
	}
	return;
}
