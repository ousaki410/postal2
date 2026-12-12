Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawSwirl'
function DrawSwirl()
{
	local @NULL UseCanvas;

	UseCanvas.Style = 5;
	i = 0;
	J0x18:

	// End:0x17C [Loop If]
	if(__NFUN_150__(i, curswirl.Length))
	{
		// End:0x172
		if(__NFUN_129__(curswirl[i].bInActive))
		{
			UseCanvas.SetPos(__NFUN_171__(curswirl[i].X, CanvasWidth), __NFUN_171__(curswirl[i].Y, CanvasHeight));
			UseCanvas.SetDrawColor(byte(curswirl[i].Red), byte(curswirl[i].Green), byte(curswirl[i].Blue), byte(curswirl[i].Alpha));
			UseCanvas.__NFUN_466__(curswirl[i].Tex, __NFUN_171__(curswirl[i].Scale, float(UseCanvas.SizeX)), __NFUN_171__(curswirl[i].Scale, float(UseCanvas.SizeY)), 0.0000000, 0.0000000, float(curswirl[i].Tex.USize), float(curswirl[i].Tex.VSize));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x18;
	}
	return;
}
