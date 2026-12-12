Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Telepad.SaveNearbyPawns'
function SaveNearbyPawns()
{
	local @NULL PlayerPawn;

	// End:0xA6
	foreach __NFUN_321__(Class'FPSGame.FPSPawn', NearbyPawn, UseRadius, UseLoc)
	{
		// End:0xA5
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(NearbyPawn, PlayerPawn), NearbyPawn.bCanTeleportWithPlayer), __NFUN_151__(NearbyPawn.Health, 0)))
		{
			P2GameInfoSingle(Level.Game).TheGameState.SavePawnForTeleport(NearbyPawn, PlayerPawn);
			// End:0xA5
			if(NearbyPawn.bPersistent)
			{
				NearbyPawn.Health = 0;
			}
		}		
	}	
	return;
}
