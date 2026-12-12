Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.FindNewHaters'
function FindNewHaters()
{
	local int HaterIndex;

	__NFUN_165__(HaterIndex);
	J0x07:

	// End:0x51 [Loop If]
	if(__NFUN_150__(HaterIndex, gs.CurrentHaters.Length))
	{
		// End:0x47
		if(__NFUN_154__(int(gs.CurrentHaters[HaterIndex].Revealed), 0))
		{
			return HaterIndex;
		}
		__NFUN_165__(HaterIndex);
		// [Loop Continue]
		goto J0x07;
	}
	return -1;
	return;
}
