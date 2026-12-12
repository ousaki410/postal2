Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0xD3
	if(bStartupRandomization)
	{
		RandomizeAttribute(VoicePitch, 0.2000000, 0.7000000, 0.5000000);
		// End:0xD3
		if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicZombies()))
		{
			// End:0x7C
			if(__NFUN_119__(OldBodyMesh, none))
			{
				SetMyMesh(OldBodyMesh,, true);
			}
			// End:0x92
			if(__NFUN_119__(OldBodySkin, none))
			{
				SetMySkin(OldBodySkin);
			}
			// End:0xB2
			if(__NFUN_119__(OldHeadMesh, none))
			{
				myHead.LinkMesh(OldHeadMesh, true);
			}
			// End:0xD3
			if(__NFUN_119__(OldHeadSkin, none))
			{
				myHead.Skins[0] = OldHeadSkin;
			}
		}
	}
	return;
}
