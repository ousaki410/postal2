Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ScriptedController.Scripting.DisplayDebug'
function DisplayDebug()
{
	local @NULL Canvas;

	super(AIController).DisplayDebug(Canvas, YL, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("AIScript ", string(SequenceScript)), " ActionNum "), string(ActionNum)), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	CurrentAction.DisplayDebug(Canvas, YL, YPos);
	return;
}
