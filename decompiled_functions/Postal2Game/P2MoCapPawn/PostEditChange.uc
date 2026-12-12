Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PostEditChange'
event PostEditChange()
{
	// End:0x5D
	if(__NFUN_114__(Skins[0], none))
	{
		// End:0x4A
		if(__NFUN_114__(default.Skins[0], none))
		{
			__NFUN_232__(__NFUN_112__("Missing default value for Skins[0] for ", string(self)));
		}
		SetMySkin(default.Skins[0]);
		EditorSkinChange();
	}
	// End:0xA3
	if(__NFUN_132__(__NFUN_130__(__NFUN_114__(LastSkin, none), __NFUN_119__(Skins[0], default.Skins[0])), __NFUN_130__(__NFUN_119__(LastSkin, none), __NFUN_119__(Skins[0], LastSkin))))
	{
		EditorSkinChange();
	}
	return;
}
