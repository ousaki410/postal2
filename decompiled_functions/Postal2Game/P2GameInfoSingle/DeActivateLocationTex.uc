Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.DeActivateLocationTex'
function DeActivateLocationTex()
{
	local string UniqueName;

	// End:0xB3
	if(__NFUN_130__(__NFUN_129__(TheGameState.bIsApocalypse), FindErrand(UniqueName, Day, Errand)))
	{
		Days[Day].DeActivateLocationTex(Errand);
		i = TheGameState.LocationTexDeActivatedErrands.Length;
		TheGameState.LocationTexDeActivatedErrands.Insert(i, 1);
		TheGameState.LocationTexDeActivatedErrands[i].Day = Day;
		TheGameState.LocationTexDeActivatedErrands[i].Errand = Errand;		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("P2GameInfoSingle.DeActiveErrand(): ERROR: Couldn't find errand with UniqueName=", UniqueName));
	}
	return;
}
