Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerWeapon.MakePawnLightning'
function MakePawnLightning()
{
	local @NULL AttachPawn;

	// End:0xA6
	if(__NFUN_114__(PlayerController(AttachPawn.Controller), none))
	{
		// End:0x3C
		if(__NFUN_130__(__NFUN_119__(mypawnlightning, none), __NFUN_119__(EffectsPawn, none)))
		{
			DetachFromBone(mypawnlightning);
		}
		// End:0x56
		if(__NFUN_114__(mypawnlightning, none))
		{
			mypawnlightning = __NFUN_278__(Class'FX.ShockerPawnLightning', self);
		}
		EffectsPawn = AttachPawn;
		// End:0x8D
		if(__NFUN_119__(P2MoCapPawn(EffectsPawn), none))
		{
			EffectsPawn.AttachToBone(mypawnlightning, 'MALE01 pelvis');			
		}
		else
		{
			EffectsPawn.AttachToBone(mypawnlightning, 'Bip01 pelvis');
		}
	}
	return;
}
