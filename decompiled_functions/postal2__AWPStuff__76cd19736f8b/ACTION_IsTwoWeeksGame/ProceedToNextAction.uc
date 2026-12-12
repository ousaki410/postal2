Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ACTION_IsTwoWeeksGame.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	Game = P2GameInfoSingle(C.Level.Game);
	__NFUN_161__(C.ActionNum, 1);
	// End:0x49
	if(__NFUN_114__(Game, none))
	{
		ProceedToSectionEnd(C);
	}
	// End:0x6E
	if(__NFUN_243__(Game.TwoWeeksGame(), bIs))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
