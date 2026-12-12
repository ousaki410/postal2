Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.DetermineThreat'
function DetermineThreat()
{
	local float ReturnValue;

	// End:0x58
	if(__NFUN_151__(Health, 0))
	{
		// End:0x33
		if(__NFUN_119__(LambController(Controller), none))
		{
			return LambController(Controller).DetermineThreat();			
		}
		else
		{
			// End:0x58
			if(__NFUN_119__(P2Player(Controller), none))
			{
				return P2Player(Controller).DetermineThreat();
			}
		}
	}
	return 0.0000000;
	return;
}
