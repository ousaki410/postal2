Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.RampDifficulty'
function RampDifficulty()
{
	local float gamediff;

	gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
	diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x70
	if(__NFUN_119__(PLZombie(Pawn), none))
	{
		__NFUN_184__(diffoffset, PLZombie(Pawn).GenDifficultyMod);
	}
	// End:0xB6
	if(__NFUN_181__(diffoffset, float(0)))
	{
		__NFUN_184__(ZPawn.GenAnimSpeed, __NFUN_171__(diffoffset, 0.0900000));
		ZPawn.DefAnimSpeed = ZPawn.GenAnimSpeed;
	}
	return;
}
