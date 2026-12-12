Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.SpitRock.Notify_DoAttack'
function Notify_DoAttack()
{
	local @NULL rock;

	global.Notify_DoAttack();
	MaybeSpitPowerup();
	usecoords = MyPawn.GetBoneCoords('mouf');
	TraceStart = usecoords.Origin;
	rock = __NFUN_278__(Spit_Rock_Class, Pawn,, TraceStart, __NFUN_320__(true));
	TossDir = MyPawn.GetBoneRotation('mouf', 1);
	TossDir.Pitch = Rotator(__NFUN_216__(Dude.Location, TraceStart)).Pitch;
	__NFUN_161__(TossDir.Pitch, int(2048.0000000));
	rock.Velocity = rock.GetThrownVelocity(Pawn, TossDir, 1.0000000);
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("Throw Rock: Spawned", string(rock)), "at Velocity"), string(rock.Velocity)));
	return;
}
