Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.ClearMessage'
function ClearMessage()
{
	local @NULL M;

	M.Message = none;
	M.Switch = 0;
	M.RelatedPRI = none;
	M.OptionalObject = none;
	M.EndOfLife = 0.0000000;
	M.StringMessage = "";
	M.DrawColor = Class'Engine.Canvas'.static.MakeColor(255, 255, 255);
	M.XL = 0.0000000;
	M.bDrawing = false;
	return;
}
