Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupAppearance'
function SetupAppearance()
{
	local @NULL cham;

	// End:0x75
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		cham = P2GameInfo(Level.Game).GetChameleon();
		// End:0x75
		if(__NFUN_119__(cham, none))
		{
			// End:0x65
			if(bChameleon)
			{
				cham.pick(self, ChameleonGender);
			}
			cham.ExtraSetup(self);
		}
	}
	return;
}
