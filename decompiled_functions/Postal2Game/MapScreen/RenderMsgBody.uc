Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.RenderMsgBody'
function RenderMsgBody()
{
	local @NULL Canvas;

	// End:0x2C1
	if(GetPlayer().RemindPlayerOfErrands())
	{
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.Style = GetPlayer().myHUD.5;
		Canvas.SetDrawColor(255, 255, 255, 180);
		Canvas.__NFUN_466__(BlackBox, float(Canvas.SizeX), __NFUN_171__(float(Canvas.SizeY), __NFUN_174__(__NFUN_174__(ReminderMsgY, __NFUN_171__(ReminderYInc, float(5))), 0.0100000)), 0.0000000, 0.0000000, float(BlackBox.USize), float(BlackBox.VSize));
		UseY = ReminderMsgY;
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(ReminderMsgX, Canvas.ClipX), __NFUN_171__(UseY, Canvas.ClipY), ReminderMessage1, 1, false, 2);
		__NFUN_184__(UseY, ReminderYInc);
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(ReminderMsgX, Canvas.ClipX), __NFUN_171__(UseY, Canvas.ClipY), ReminderMessage2, 1, false, 2);
		__NFUN_184__(UseY, ReminderYInc);
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(ReminderMsgX, Canvas.ClipX), __NFUN_171__(UseY, Canvas.ClipY), ReminderMessage3, 1, false, 2);
		__NFUN_184__(UseY, ReminderYInc);
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(ReminderMsgX, Canvas.ClipX), __NFUN_171__(UseY, Canvas.ClipY), ReminderMessage4, 1, false, 2);
		__NFUN_184__(UseY, ReminderYInc);
		MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(ReminderMsgX, Canvas.ClipX), __NFUN_171__(UseY, Canvas.ClipY), ReminderMessage5, 1, false, 2);
	}
	super.RenderMsgBody(Canvas);
	return;
}
