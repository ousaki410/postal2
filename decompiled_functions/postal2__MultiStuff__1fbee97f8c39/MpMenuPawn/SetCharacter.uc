Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MpMenuPawn.SetCharacter'
function SetCharacter()
{
	local Class CharacterClass;

	SwitchToNewMesh(CharacterClass.default.Mesh, CharacterClass.default.Skins[0], CharacterClass.default.HeadMesh, CharacterClass.default.HeadSkin, CharacterClass.default.CoreSPMesh);
	DestroyBoltons();
	i = 0;
	J0x5B:

	// End:0x91 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		Boltons[i] = CharacterClass.default.Boltons[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5B;
	}
	SetupBoltons();
	bUnlit = true;
	myHead.bUnlit = true;
	i = 0;
	J0xB7:

	// End:0xFF [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0xF5
		if(__NFUN_119__(Boltons[i].part, none))
		{
			Boltons[i].part.bUnlit = true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB7;
	}
	return;
}
