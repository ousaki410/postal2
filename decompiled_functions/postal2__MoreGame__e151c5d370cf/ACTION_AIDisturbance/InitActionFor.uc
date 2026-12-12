Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_AIDisturbance.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	Game = P2GameInfoSingle(C.Level.Game);
	// End:0x7C
	if(__NFUN_119__(Game, none))
	{
		// End:0x5E
		if(__NFUN_129__(bPlayerDidIt))
		{
			// End:0x5A
			foreach C.__NFUN_304__(Class'FPSGame.FPSPawn', didItPawn, NPCDidItTag)
			{
				// End:0x5A
				break;				
			}						
		}
		else
		{
			didItPawn = Game.GetPlayer().MyPawn;
		}
	}
	// End:0xAA
	if(__NFUN_114__(didItPawn, none))
	{
		__NFUN_232__(__NFUN_168__(ActionString, " Error! No DidIt pawn"));		
	}
	else
	{
		// End:0xCC
		foreach C.__NFUN_304__(Class'Engine.Actor', Other, ThingDoneToTag)
		{
			// End:0xCC
			break;			
		}		
		// End:0x15A
		if(__NFUN_130__(__NFUN_119__(DisturbanceMarker, none), __NFUN_119__(Other, none)))
		{
			ADanger = Game.__NFUN_278__(DisturbanceMarker, Other,, Other.Location);
			ADanger.CreatorPawn = didItPawn;
			ADanger.OriginActor = Other;
			// End:0x157
			if(__NFUN_114__(BlipMarker(ADanger), none))
			{
				ADanger.NotifyAndDie();
			}			
		}
		else
		{
			__NFUN_232__(__NFUN_168__(ActionString, " Error! No disturbance or ThingDoneItTo!"));
		}
	}
	return false;
	return;
}
