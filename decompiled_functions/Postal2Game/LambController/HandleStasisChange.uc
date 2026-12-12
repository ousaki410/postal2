Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.HandleStasisChange'
function HandleStasisChange()
{
	local @NULL con;

	// End:0x8E
	if(bPendingStasis)
	{
		// End:0x7D
		if(__NFUN_129__(bStasis))
		{
			// End:0x77
			if(__NFUN_129__(SafeToGoIntoStasis(1000.0000000)))
			{
				// End:0x75
				if(__NFUN_154__(P2GameInfo(Level.Game).LogStasis, 1))
				{
					__NFUN_231__(__NFUN_168__(string(self), "Too close to player to go into stasis."));
				}
				return;
			}
			GoIntoStasis();
		}
		// End:0x8E
		if(bStasis)
		{
			bPendingStasis = false;
		}
	}
	return;
}
