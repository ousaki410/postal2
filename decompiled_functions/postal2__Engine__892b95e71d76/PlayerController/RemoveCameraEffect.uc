Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.RemoveCameraEffect'
event RemoveCameraEffect()
{
	local @NULL ExEffect;

	EffectIndex = 0;
	J0x07:

	// End:0x44 [Loop If]
	if(__NFUN_150__(EffectIndex, CameraEffects.Length))
	{
		// End:0x3A
		if(__NFUN_114__(CameraEffects[EffectIndex], ExEffect))
		{
			CameraEffects.Remove(EffectIndex, 1);
			return;
		}
		__NFUN_165__(EffectIndex);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
