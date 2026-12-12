Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.RemoveHaters'
function RemoveHaters()
{
	local name HateClass;

	// End:0x8D
	if(__NFUN_255__(HateClass, 'None'))
	{
		i = 0;
		J0x16:

		// End:0x56 [Loop If]
		if(__NFUN_150__(i, CurrentHaters.Length))
		{
			// End:0x4C
			if(__NFUN_254__(CurrentHaters[i].ClassName, HateClass))
			{
				CurrentHaters.Remove(i, 1);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x16;
		}
		// End:0x8C
		foreach __NFUN_313__(Class'FPSGame.FPSPawn', P)
		{
			// End:0x8B
			if(P.__NFUN_303__(HateClass))
			{
				P.bPlayerIsEnemy = false;
			}			
		}		
	}
	return;
}
