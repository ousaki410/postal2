Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpawnFlamethrower'
function SpawnFlamethrower()
{
	local @NULL NewFlamethrower;

	// End:0x0D
	if(__NFUN_114__(FlamethrowerEmitterClass, none))
	{
		return;
	}
	// End:0x1E
	if(__NFUN_119__(MyFlamethrower, none))
	{
		DespawnFlamethrower();
	}
	NewFlamethrower = __NFUN_278__(FlamethrowerEmitterClass, self);
	// End:0xF0
	if(__NFUN_119__(NewFlamethrower, none))
	{
		MyPawn.AttachToBone(NewFlamethrower, 'mouf');
		NewFlamethrower.SetRelativeLocation(FlamethrowerRelLoc);
		NewFlamethrower.SetRelativeRotation(FlamethrowerRelRot);
		MyFlamethrower = NewFlamethrower;
		dlog(__NFUN_168__("Spawned and attached flamethrower", string(MyFlamethrower)));
		// End:0xF0
		if(__NFUN_119__(FlamethrowerSound, none))
		{
			MyFlamethrower.__NFUN_264__(FlamethrowerSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
	}
	return;
}
