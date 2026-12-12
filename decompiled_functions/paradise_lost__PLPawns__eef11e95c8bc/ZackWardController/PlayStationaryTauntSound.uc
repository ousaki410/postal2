Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.PlayStationaryTauntSound'
function PlayStationaryTauntSound()
{
	local float SoundDuration;

	StationaryTaunt = StationaryTaunts[__NFUN_167__(StationaryTaunts.Length)];
	Pawn.__NFUN_264__(StationaryTaunt, 5, 2.0000000, false, 500.0000000);
	SoundDuration = GetSoundDuration(StationaryTaunt);
	AddTimer(__NFUN_174__(SoundDuration, GetRangeValue(StationaryTauntInterval)), 'PlayStationaryTauntSound', false);
	return;
}
