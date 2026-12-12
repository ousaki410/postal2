Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.CheatManager.Fly'
exec function Fly()
{
	Outer.Pawn.UnderWaterTime = Outer.Pawn.default.UnderWaterTime;
	Outer.ClientMessage("You feel much lighter");
	Outer.Pawn.__NFUN_262__(true, true, true);
	Outer.Pawn.bCollideWorld = true;
	Outer.bCheatFlying = true;
	Outer.__NFUN_113__('PlayerFlying');
	return;
}
