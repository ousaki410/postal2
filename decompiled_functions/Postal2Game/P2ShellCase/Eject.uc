Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2ShellCase.Eject'
function Eject()
{
	local @NULL Vel;

	// End:0x95
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none)))
	{
		LifeSpan = float(P2GameInfoSingle(Level.Game).xManager.ShellLifetime);
		SoundVol = P2GameInfoSingle(Level.Game).xManager.ShellSoundVol;
	}
	Velocity = Vel;
	RandSpin(100000.0000000);
	// End:0xF8
	if(__NFUN_130__(__NFUN_119__(Instigator, none), Instigator.HeadVolume.bWaterVolume))
	{
		Velocity = __NFUN_212__(Velocity, __NFUN_174__(0.2000000, __NFUN_171__(__NFUN_195__(), 0.2000000)));
		bHasBounced = true;
	}
	return;
}
