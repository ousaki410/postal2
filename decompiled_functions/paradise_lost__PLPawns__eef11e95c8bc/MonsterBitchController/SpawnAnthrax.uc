Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpawnAnthrax'
function SpawnAnthrax()
{
	local @NULL NewGas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(GasCloudClass, none), __NFUN_114__(GasEmitterClass, none)))
	{
		return;
	}
	// End:0x2B
	if(__NFUN_119__(MyGas, none))
	{
		DespawnAnthrax();
	}
	NewGas = __NFUN_278__(GasEmitterClass, self);
	// End:0xFC
	if(__NFUN_119__(NewGas, none))
	{
		MyPawn.AttachToBone(NewGas, 'mouf');
		NewGas.SetRelativeLocation(FlamethrowerRelLoc);
		NewGas.SetRelativeRotation(GasRelRot);
		// End:0xC0
		if(__NFUN_119__(GasSound, none))
		{
			NewGas.__NFUN_264__(GasSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
		MyGas = NewGas;
		dlog(__NFUN_168__("Spawned and attached gas emitter", string(MyGas)));
	}
	return;
}
