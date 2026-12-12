Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.RecordPickup'
function RecordPickup()
{
	local name PName;

	i = GottenPickups.Length;
	GottenPickups.Insert(i, 1);
	GottenPickups[i].PickupName = PName;
	GottenPickups[i].LevelName = P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL());
	// End:0xC3
	if(__NFUN_124__(__NFUN_234__(GottenPickups[i].LevelName, 4), ".fuk"))
	{
		GottenPickups[i].LevelName = __NFUN_128__(GottenPickups[i].LevelName, __NFUN_147__(__NFUN_125__(GottenPickups[i].LevelName), 4));
	}
	return;
}
