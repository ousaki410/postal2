Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.TauntDeadDude.BeginState'
function BeginState()
{
	local int i;

	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	i = __NFUN_167__(GestureAnims.Length);
	VictoryDuration = PlayVictoryTauntSound();
	PlayAnimByDuration(GestureAnims[i], VictoryDuration);
	__NFUN_280__(VictoryDuration, false);
	RemoveTimerByID('PlayCombatTauntSound');
	return;
}
