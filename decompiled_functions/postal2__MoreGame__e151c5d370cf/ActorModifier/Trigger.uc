Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ActorModifier.Trigger'
event Trigger()
{
	local @NULL Other;

	// End:0xB7
	foreach __NFUN_304__(Class'Engine.Actor', A, ActorTag)
	{
		// End:0x34
		if(__NFUN_119__(StaticMesh, none))
		{
			A.SetStaticMesh(NewStaticMesh);
		}
		// End:0x53
		if(__NFUN_119__(NewTexture, none))
		{
			A.Texture = NewTexture;
		}
		// End:0xB6
		if(__NFUN_151__(NewSkins.Length, 0))
		{
			A.Skins.Length = NewSkins.Length;
			i = 0;
			J0x7C:

			// End:0xB6 [Loop If]
			if(__NFUN_150__(i, NewSkins.Length))
			{
				A.Skins[i] = NewSkins[i];
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x7C;
			}
		}		
	}	
	return;
}
