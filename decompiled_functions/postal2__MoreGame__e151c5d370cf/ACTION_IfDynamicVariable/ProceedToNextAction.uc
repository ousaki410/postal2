Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_IfDynamicVariable.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	Game = P2GameInfoSingle(C.Level.Game);
	// End:0x7B
	if(__NFUN_119__(Game, none))
	{
		usegs = Game.TheGameState;
		// End:0x7B
		if(__NFUN_119__(usegs, none))
		{
			bResult = usegs.CompareDynamicVariable(VarName, VarType, Operator, Number, Text);
		}
	}
	__NFUN_161__(C.ActionNum, 1);
	// End:0xA2
	if(__NFUN_129__(bResult))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
