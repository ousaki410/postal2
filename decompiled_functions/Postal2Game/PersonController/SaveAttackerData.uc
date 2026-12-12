Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SaveAttackerData'
function SaveAttackerData()
{
	local @NULL ThisGuy;

	// End:0x19
	if(__NFUN_119__(ThisGuy, none))
	{
		UseGuy = ThisGuy;		
	}
	else
	{
		UseGuy = Attacker;
	}
	LastAttackerPos = UseGuy.Location;
	// End:0x6F
	if(__NFUN_114__(ThisGuy, PlayerAttackedMe))
	{
		PlayerAttackTime = Level.TimeSeconds;
		OldPlayerPos = UseGuy.Location;
	}
	// End:0x8E
	if(__NFUN_129__(bDontUpdateAttackerTime))
	{
		AttackerLastTime = Level.TimeSeconds;
	}
	// End:0xDF
	if(__NFUN_130__(__NFUN_180__(UseGuy.Velocity.X, float(0)), __NFUN_180__(UseGuy.Velocity.Y, float(0))))
	{
		LastAttackerDir = Vector(UseGuy.Rotation);		
	}
	else
	{
		LastAttackerDir = UseGuy.Velocity;
	}
	LastAttackerDir = __NFUN_226__(LastAttackerDir);
	return;
}
