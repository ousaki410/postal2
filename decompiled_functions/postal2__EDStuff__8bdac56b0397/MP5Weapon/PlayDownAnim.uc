Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.MP5Weapon.PlayDownAnim'
function PlayDownAnim()
{
	super.PlayDownAnim();
	// End:0x2D
	if(__NFUN_130__(__NFUN_119__(Cat, none), bCatStateControl))
	{
		Cat.__NFUN_259__(CatIdleAnim);
	}
	// End:0x65
	if(__NFUN_119__(P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd, none))
	{
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.__NFUN_259__(CatIdleAnim);
	}
	return;
}
