Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.Notify_SpawnShell'
function Notify_SpawnShell()
{
	local @NULL Start;

	// End:0x0D
	if(__NFUN_114__(ShellClass, none))
	{
		return;
	}
	// End:0x1A5
	if(__NFUN_130__(__NFUN_130__(Level.Game.bIsSingleplayer, __NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none)), P2GameInfoSingle(Level.Game).xManager.bShellCases))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		// End:0xB7
		if(IsFirstPersonView())
		{
			Start = SM.Location;			
		}
		else
		{
			Start = ThirdPersonActor.Location;
		}
		AdjustedAim = Instigator.AdjustAim(AmmoType, Start, int(__NFUN_171__(float(2), aimerror)));
		shell = __NFUN_278__(ShellClass, Instigator,, Start, AdjustedAim);
		// End:0x1A5
		if(__NFUN_119__(shell, none))
		{
			shell.SetDrawScale(ShellScale);
			shell.AmbientGlow = AmbientGlow;
			shell.Eject(__NFUN_215__(__NFUN_215__(__NFUN_212__(__NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.2000000), 0.2000000), Y), ShellSpeedY), __NFUN_212__(__NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.3000000), 0.3000000), Z), ShellSpeedZ)), Instigator.Velocity));
		}
	}
	return;
}
