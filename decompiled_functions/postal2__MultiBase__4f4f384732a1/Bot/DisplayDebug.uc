Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.DisplayDebug'
function DisplayDebug()
{
	local @NULL Canvas;

	super(AIController).DisplayDebug(Canvas, YL, YPos);
	Canvas.SetDrawColor(255, 255, 255);
	Squad.DisplayDebug(Canvas, YL, YPos);
	// End:0xBC
	if(__NFUN_119__(GoalScript, none))
	{
		Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     ", GoalString), " goalscript "), GetItemName(string(GoalScript))), " Sniping "), string(IsSniping())), " target "), string(Target)), false);		
	}
	else
	{
		Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     ", GoalString), " NO goalscript  target "), string(Target)), " Formation "), string(FormationPosition)), false);
	}
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	return;
}
