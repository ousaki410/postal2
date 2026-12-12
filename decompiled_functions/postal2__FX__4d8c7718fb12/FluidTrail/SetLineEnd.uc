Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.SetLineEnd'
function SetLineEnd()
{
	local @NULL StartPos;

	SuperSpriteEmitter(Emitters[0]).LineStart = StartPos;
	SuperSpriteEmitter(Emitters[0]).LineEnd = EndPos;
	LastEndPoint = EndPos;
	// End:0x91
	if(__NFUN_119__(Dripper, none))
	{
		// End:0x7E
		if(__NFUN_119__(Dripper.Emitters[0], none))
		{
			Dripper.SetLine(StartPos, EndPos);			
		}
		else
		{
			Dripper.__NFUN_279__();
			Dripper = none;
		}
	}
	return;
}
