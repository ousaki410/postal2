Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Controller.DisplayDebug'
function DisplayDebug()
{
	local @NULL Canvas;

	// End:0x22
	if(__NFUN_114__(Pawn, none))
	{
		super.DisplayDebug(Canvas, YL, YPos);
		return;
	}
	Canvas.SetDrawColor(255, 0, 0);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("CONTROLLER ", GetItemName(string(self))), " Pawn "), string(Pawn)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("     STATE: ", string(__NFUN_284__())), " Timer: "), string(TimerCounter)), " Enemy "), string(Enemy)), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	// End:0x13D
	if(__NFUN_114__(PlayerReplicationInfo, none))
	{
		Canvas.__NFUN_465__("     NO PLAYERREPLICATIONINFO", false);		
	}
	else
	{
		PlayerReplicationInfo.DisplayDebug(Canvas, YL, YPos);
	}
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	return;
}
