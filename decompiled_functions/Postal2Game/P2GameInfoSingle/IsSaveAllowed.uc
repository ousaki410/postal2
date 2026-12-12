Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.IsSaveAllowed'
function IsSaveAllowed()
{
	local @NULL Player;

	// End:0x99
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bSafeToSave, __NFUN_129__(Level.IsDemoBuild())), __NFUN_129__(IsPreGame())), __NFUN_129__(IsFinishedDayMap())), __NFUN_119__(Player, none)), __NFUN_132__(__NFUN_132__(__NFUN_129__(InNightmareMode()), __NFUN_129__(bNightmareSave)), bIsCheckpoint)), Player.IsSaveAllowed()), __NFUN_132__(__NFUN_129__(bDisallowSave), bIsCheckpoint)))
	{
		return true;
	}
	return false;
	return;
}
