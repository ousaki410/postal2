Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetupHead'
function SetupHead()
{
	local @NULL cham;

	// End:0x9A
	if(__NFUN_119__(P2GameInfo(Level.Game), none))
	{
		cham = P2GameInfo(Level.Game).GetChamelHead();
		// End:0x9A
		if(__NFUN_119__(cham, none))
		{
			// End:0x74
			if(__NFUN_114__(HeadSkin, none))
			{
				cham.pick(self, MyGender, MyRace, MyBody);				
			}
			else
			{
				// End:0x9A
				if(__NFUN_114__(HeadMesh, none))
				{
					HeadMesh = cham.GetRelatedMesh(self, HeadSkin);
				}
			}
		}
	}
	return;
}
