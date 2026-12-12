Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredBlockingVolume.ToggleCollisionTo'
function ToggleCollisionTo()
{
	local bool bNewCollision;

	// End:0x5C
	if(bNewCollision)
	{
		__NFUN_262__(bOCollideActors, bOBlockActors, bOBlockPlayers);
		bCollideWorld = bOCollideWorld;
		bBlockZeroExtentTraces = bOBlockZeroExtentTraces;
		bBlockNonZeroExtentTraces = bOBlockNonZeroExtentTraces;
		KSetBlockKarma(bOBlockKarma);
		bCollisionStatus = true;		
	}
	else
	{
		__NFUN_262__(false, false, false);
		bCollideWorld = false;
		bBlockZeroExtentTraces = false;
		bBlockNonZeroExtentTraces = false;
		KSetBlockKarma(false);
		bCollisionStatus = false;
	}
	return;
}
