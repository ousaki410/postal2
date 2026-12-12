Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.DisplayDebug'
simulated function DisplayDebug()
{
	local @NULL Canvas;

	super(Pawn).DisplayDebug(Canvas, YL, YPos);
	Canvas.SetDrawColor(255, 255, 255);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("movement anims 0:", string(MovementAnims[0])), ", 1:"), string(MovementAnims[1])), ", 2:"), string(MovementAnims[2])), ", 3:"), string(MovementAnims[3])));
	__NFUN_184__(YPos, YL);
	return;
}
