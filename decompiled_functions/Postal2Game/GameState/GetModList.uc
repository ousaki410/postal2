Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.GetModList'
function GetModList()
{
	local string ReturnValue;

	M = Level.Game.BaseMutator.NextMutator;
	J0x26:

	// End:0x8A [Loop If]
	if(__NFUN_119__(M, none))
	{
		// End:0x47
		if(__NFUN_129__(bFirst))
		{
			bFirst = true;			
		}
		else
		{
			ModList = __NFUN_112__(ModList, ", ");
		}
		ModList = __NFUN_112__(ModList, M.FriendlyName);
		M = M.NextMutator;
		// [Loop Continue]
		goto J0x26;
	}
	return ModList;
	return;
}
