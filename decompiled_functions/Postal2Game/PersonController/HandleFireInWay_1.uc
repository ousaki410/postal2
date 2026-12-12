Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToTargetFromDanger.HandleFireInWay'
function HandleFireInWay()
{
	local @NULL ThisFire;

	dfire = __NFUN_225__(__NFUN_216__(ThisFire.Location, MyPawn.Location));
	ddanger = __NFUN_225__(__NFUN_216__(DangerPos, MyPawn.Location));
	dtotal = __NFUN_174__(dfire, ddanger);
	newbadpoint = __NFUN_215__(__NFUN_213__(__NFUN_172__(ddanger, dtotal), ThisFire.Location), __NFUN_213__(__NFUN_172__(dfire, dtotal), DangerPos));
	Dir = __NFUN_226__(__NFUN_216__(MyPawn.Location, newbadpoint));
	checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(UseSafeRangeMin, Dir));
	GetMovePointOrHugWalls(checkpoint, MyPawn.Location, UseSafeRangeMin, true);
	EndGoal = none;
	endpoint = checkpoint;
	return;
}
