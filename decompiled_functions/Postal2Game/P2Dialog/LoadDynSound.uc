Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Dialog.LoadDynSound'
function LoadDynSound()
{
	local @NULL ds;

	ds.Snd = Sound(DynamicLoadObject(ds.Name, Class'Engine.Sound', true));
	// End:0x80
	if(__NFUN_130__(__NFUN_114__(ds.Snd, none), __NFUN_154__(0, 1)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_168__(string(self), "LoadDynSound(): ERROR: Couldn't load sound: "), ds.Name));
	}
	return;
}
