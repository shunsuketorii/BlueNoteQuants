// BlueNote Quants 1.02 - 2024 to 2026 full-sample policy.
// Actual broker orders. Research fit is NOT forward performance.
// One dedicated hedging account, one terminal and one instance.
#property strict
#property version "1.02"
#property description "Six XM cash indices only. Live orders require permission. Fitted through Dec 2026."
#include <Trade/Trade.mqh>
#define NS 6
input group "Strategy Tester only"
input int TesterWinterUTC=2;
input bool TesterUseUS_DST=true;
input bool TesterEntries=true;
input bool TesterDiagnostics=true;
input group "Order permission"
input bool EnableEntries=false;
input long AuthorizedLogin=0;
input bool AllowRealAccount=false;
input group "Sizing and limits"
input double ExposureScale=0.80;
input double DailyLossPct=2.0;
input double PeakLossPct=10.0;
input int MaxDeviationPoints=10;
string sym[NS]={"FRA40Cash","GER40Cash","JP225Cash","US100Cash","US30Cash","US500Cash"};
#define NE 20
struct Expert {int id; int sym; int leverage; double tp; double sl; int bars; int fast; int first; int last; int cap; int slots;};
Expert ex[NE]={
{527,0,20,0.01,0.10,18,1,8,12,1,512},
{682,1,20,0.10,0.10,9,0,8,12,2,1024},
{709,1,10,0.10,0.05,9,0,0,12,1,68},
{718,1,20,0.05,0.10,9,0,0,12,1,514},
{804,2,20,0.10,0.10,9,1,4,8,4,128},
{814,2,10,0.02,0.05,9,0,0,12,1,64},
{827,2,5,0.10,0.05,18,1,8,12,1,1024},
{831,2,10,0.02,0.10,18,0,4,8,1,32},
{832,2,3,0.10,0.10,18,0,8,12,2,2560},
{1004,3,10,0.10,0.10,18,0,0,12,1,2049},
{1007,3,10,0.10,0.10,18,0,0,12,1,256},
{1014,3,10,0.05,0.10,18,0,8,12,1,1024},
{1035,3,20,0.10,0.10,18,1,4,8,2,224},
{1054,4,20,0.05,0.10,9,1,0,4,1,2},
{1055,4,10,0.01,0.10,18,1,0,12,2,2048},
{1077,4,20,0.10,0.10,9,1,0,4,2,12},
{1079,4,10,0.10,0.10,18,0,0,4,1,1},
{1080,5,20,0.01,0.10,9,0,0,4,1,2},
{1084,5,20,0.10,0.10,9,0,0,4,1,12},
{1086,5,20,0.10,0.10,18,0,0,4,1,1}
};
int actions[NE][12][5][8];
void LoadPolicy(){
 actions[0][9][1][4]=1;
 actions[0][9][1][7]=2;
 actions[0][11][1][4]=2;
 actions[1][9][1][1]=2;
 actions[1][9][2][1]=2;
 actions[1][10][1][0]=2;
 actions[1][10][1][4]=1;
 actions[1][10][2][0]=2;
 actions[1][10][2][4]=1;
 actions[2][0][1][1]=2;
 actions[2][1][1][4]=2;
 actions[2][2][1][0]=2;
 actions[2][2][1][4]=1;
 actions[2][2][1][6]=2;
 actions[2][3][1][1]=1;
 actions[2][3][1][2]=2;
 actions[2][3][1][5]=1;
 actions[2][6][1][7]=2;
 actions[2][9][1][1]=2;
 actions[2][9][1][4]=1;
 actions[2][9][1][5]=1;
 actions[2][10][1][0]=2;
 actions[2][10][1][2]=1;
 actions[2][10][1][4]=1;
 actions[2][11][1][6]=2;
 actions[3][0][1][1]=2;
 actions[3][1][1][1]=1;
 actions[3][1][1][7]=1;
 actions[3][3][1][1]=1;
 actions[3][3][1][3]=1;
 actions[3][3][1][5]=1;
 actions[3][3][1][6]=1;
 actions[3][9][1][1]=2;
 actions[3][9][1][4]=1;
 actions[3][10][1][0]=2;
 actions[3][10][1][2]=1;
 actions[3][10][1][4]=1;
 actions[3][11][1][4]=2;
 actions[3][11][1][6]=2;
 actions[4][5][1][7]=1;
 actions[4][5][2][7]=1;
 actions[4][5][3][7]=1;
 actions[4][5][4][7]=1;
 actions[4][7][1][0]=2;
 actions[4][7][1][2]=1;
 actions[4][7][1][4]=2;
 actions[4][7][1][7]=1;
 actions[4][7][2][0]=2;
 actions[4][7][2][2]=1;
 actions[4][7][2][4]=2;
 actions[4][7][2][7]=1;
 actions[4][7][3][0]=2;
 actions[4][7][3][2]=1;
 actions[4][7][3][4]=2;
 actions[4][7][3][7]=1;
 actions[4][7][4][0]=2;
 actions[4][7][4][2]=1;
 actions[4][7][4][4]=2;
 actions[4][7][4][7]=1;
 actions[5][0][1][0]=2;
 actions[5][3][1][0]=2;
 actions[5][3][1][1]=1;
 actions[5][5][1][6]=1;
 actions[5][5][1][7]=1;
 actions[5][6][1][4]=1;
 actions[5][7][1][0]=2;
 actions[5][10][1][1]=1;
 actions[5][10][1][4]=1;
 actions[5][10][1][6]=1;
 actions[5][11][1][2]=1;
 actions[6][9][1][0]=1;
 actions[6][10][1][2]=2;
 actions[6][10][1][4]=1;
 actions[6][10][1][6]=1;
 actions[6][11][1][0]=1;
 actions[6][11][1][3]=1;
 actions[6][11][1][6]=2;
 actions[7][5][1][2]=1;
 actions[7][5][1][5]=1;
 actions[7][5][1][7]=1;
 actions[7][6][1][0]=2;
 actions[7][7][1][0]=2;
 actions[7][7][1][1]=1;
 actions[7][7][1][4]=2;
 actions[8][8][1][4]=2;
 actions[8][8][2][0]=1;
 actions[8][8][2][4]=2;
 actions[8][8][2][5]=1;
 actions[8][8][2][6]=1;
 actions[8][9][1][4]=1;
 actions[8][9][2][0]=1;
 actions[8][9][2][1]=2;
 actions[8][9][2][4]=1;
 actions[8][10][1][6]=1;
 actions[8][10][2][0]=1;
 actions[8][10][2][2]=2;
 actions[8][10][2][4]=2;
 actions[8][10][2][6]=1;
 actions[8][11][1][0]=1;
 actions[8][11][1][1]=2;
 actions[8][11][1][3]=1;
 actions[8][11][1][4]=1;
 actions[8][11][1][5]=1;
 actions[8][11][2][0]=1;
 actions[8][11][2][1]=2;
 actions[8][11][2][3]=1;
 actions[8][11][2][4]=1;
 actions[8][11][2][5]=1;
 actions[9][0][1][3]=2;
 actions[9][0][1][7]=1;
 actions[9][7][1][6]=1;
 actions[9][11][1][1]=1;
 actions[9][11][1][3]=1;
 actions[9][11][1][4]=2;
 actions[10][0][1][3]=2;
 actions[10][0][1][7]=1;
 actions[10][1][1][1]=1;
 actions[10][7][1][6]=1;
 actions[10][8][1][2]=1;
 actions[10][10][1][1]=1;
 actions[10][10][1][2]=2;
 actions[10][11][1][1]=1;
 actions[10][11][1][3]=1;
 actions[10][11][1][4]=2;
 actions[10][11][1][5]=2;
 actions[11][8][1][2]=1;
 actions[11][10][1][0]=1;
 actions[11][10][1][1]=1;
 actions[11][10][1][2]=2;
 actions[11][10][1][6]=2;
 actions[11][11][1][1]=1;
 actions[11][11][1][3]=1;
 actions[11][11][1][4]=2;
 actions[12][5][1][0]=2;
 actions[12][5][1][2]=2;
 actions[12][5][1][4]=1;
 actions[12][5][2][0]=2;
 actions[12][5][2][1]=1;
 actions[12][5][2][2]=2;
 actions[12][5][2][4]=1;
 actions[12][6][1][6]=2;
 actions[12][6][2][6]=2;
 actions[12][7][1][2]=2;
 actions[12][7][1][6]=1;
 actions[12][7][2][2]=2;
 actions[12][7][2][6]=1;
 actions[13][0][1][1]=2;
 actions[13][0][1][3]=2;
 actions[13][0][1][4]=2;
 actions[13][1][1][2]=2;
 actions[13][2][1][2]=1;
 actions[13][2][1][4]=1;
 actions[13][3][1][3]=1;
 actions[13][3][1][5]=1;
 actions[14][0][1][1]=2;
 actions[14][0][2][1]=2;
 actions[14][5][1][0]=1;
 actions[14][5][2][0]=1;
 actions[14][7][1][4]=2;
 actions[14][7][2][4]=2;
 actions[14][8][1][4]=2;
 actions[14][8][2][2]=2;
 actions[14][8][2][4]=2;
 actions[14][9][1][7]=1;
 actions[14][9][2][1]=1;
 actions[14][9][2][7]=1;
 actions[14][10][2][1]=1;
 actions[14][11][1][0]=1;
 actions[14][11][1][1]=1;
 actions[14][11][1][4]=1;
 actions[14][11][1][6]=2;
 actions[14][11][2][0]=1;
 actions[14][11][2][1]=1;
 actions[14][11][2][4]=1;
 actions[14][11][2][6]=2;
 actions[15][0][1][1]=2;
 actions[15][0][2][1]=2;
 actions[15][2][1][2]=1;
 actions[15][2][1][4]=1;
 actions[15][2][2][2]=1;
 actions[15][2][2][4]=1;
 actions[15][3][1][3]=1;
 actions[15][3][2][3]=1;
 actions[16][0][1][1]=2;
 actions[16][0][1][2]=1;
 actions[16][0][1][4]=2;
 actions[16][0][1][6]=1;
 actions[16][1][1][2]=2;
 actions[17][0][1][3]=2;
 actions[17][0][1][7]=1;
 actions[17][1][1][0]=1;
 actions[17][1][1][1]=2;
 actions[17][1][1][4]=2;
 actions[17][2][1][2]=1;
 actions[17][3][1][0]=2;
 actions[17][3][1][1]=1;
 actions[17][3][1][2]=1;
 actions[17][3][1][3]=1;
 actions[17][3][1][4]=1;
 actions[17][3][1][5]=1;
 actions[17][3][1][6]=2;
 actions[18][0][1][3]=2;
 actions[18][2][1][4]=1;
 actions[18][3][1][0]=2;
 actions[18][3][1][1]=1;
 actions[18][3][1][3]=1;
 actions[18][3][1][4]=1;
 actions[18][3][1][5]=1;
 actions[18][3][1][6]=2;
 actions[19][0][1][3]=2;
 actions[19][0][1][5]=2;
 actions[19][0][1][7]=1;
}
struct Filter {
 double e4,e8,e16,e32,variance,prev,rr[24];
 long stamp,vrtime;
 int count,nv;
};
double Smooth(double before,double x,double alpha,int gap){
 double w=MathPow(1.0-alpha,gap);
 return (before*w+alpha*x)/(w+alpha);
}
void Advance(Filter &f,long stamp,double closePx){
 int gap=(int)((stamp-f.stamp)/300);
 if(f.stamp==0){
  f.e4=closePx; f.e8=closePx; f.e16=closePx; f.e32=closePx;
 }else{
  f.e4=Smooth(f.e4,closePx,2.0/5,gap);
  f.e8=Smooth(f.e8,closePx,2.0/9,gap);
  f.e16=Smooth(f.e16,closePx,2.0/17,gap);
  f.e32=Smooth(f.e32,closePx,2.0/33,gap);
 }
 if(gap==1 && f.prev>0){
  double r=MathLog(closePx/f.prev);
  f.rr[f.count%24]=r;
  f.count++;
  f.variance=(f.nv==0 ? r*r : Smooth(f.variance,r*r,0.06,(int)((stamp-f.vrtime)/300)));
  f.nv++; f.vrtime=stamp;
 }else f.count=0;
 f.prev=closePx; f.stamp=stamp;
}
int State(Filter &f,int fast,bool green){
 if(f.count<24 || f.nv<24)return 8;
 double m=0,v=0;
 for(int i=0;i<24;i++)m+=f.rr[i]/24.0;
 for(int i=0;i<24;i++){double x=f.rr[i]-m;v+=x*x;}
 if(v<=0)return 8;
 bool rising=(fast!=0 ? f.e4>f.e16 : f.e8>f.e32);
 return (rising?4:0)+(green?2:0)+(f.variance>v/23.0?1:0);
}
int states[NS][12][2];
int Decide(int i,int slot){
 if(slot<0 || slot>=12 || (ex[i].slots&(1<<slot))==0)return 0;
 int left=ex[i].cap;
 for(int t=ex[i].first;t<=slot && left>0;t++){
  int st=states[ex[i].sym][t][ex[i].fast];
  int act=0;
  if(st>=0 && st<8)act=actions[i][t][left][st];
  if(t==slot)return act;
  if(act!=0)left--;
 }
 return 0;
}
double FloorLots(double wanted,double step,double vmin,double vmax){
 if(wanted<=0 || step<=0 || vmin<=0 || vmax<vmin)return 0;
 double n=MathFloor(MathMin(wanted,vmax)/step+1e-10)*step;
 if(n<vmin-1e-10 || n>wanted+1e-10)return 0;
 return n;
}
// Server local time -> GMT offset. US DST rule from 2007.
// A repeated hour in autumn is a Sunday outside the strategy.
int OffsetHours(int month,int day,int weekday,int hour,int winter,bool useUS){
 if(!useUS)return winter;
 int sunday=day-weekday;
 if(month<3 || month>11)return winter;
 if(month>3 && month<11)return winter+1;
 if(month==3){
  if(sunday<8 || (weekday==0 && day<=14 && hour<7+winter))return winter;
  return winter+1;
 }
 if(sunday<=0 || (weekday==0 && day<=7 && hour<6+winter))return winter+1;
 return winter;
}
const long BASE=260419000;
CTrade broker;
int lockHandle=INVALID_HANDLE;
string key;
long login;
string server;
bool available[NS];
double peak=0,baseEq=0;
datetime lastSweep=0;
bool Testing(){return (bool)MQLInfoInteger(MQL_TESTER);}
bool Diagnostic(){return Testing() && TesterDiagnostics;}
bool Reject(string name,string why){
 if(Diagnostic())Print("BNI102 SKIP ",name," ",why);
 return false;
}
datetime UTCFor(datetime now){
 if(!Testing())return TimeGMT();
 MqlDateTime p={};
 if(!TimeToStruct(now,p))return 0;
 int h=OffsetHours(p.mon,p.day,p.day_of_week,p.hour,TesterWinterUTC,TesterUseUS_DST);
 return now-h*3600;
}
bool IsMine(long magic){
 for(int i=0;i<NE;i++)if(magic==BASE+ex[i].id)return true;
 return false;
}
bool TradeOK(){
 if(Testing())return true;
 return (bool)TerminalInfoInteger(TERMINAL_CONNECTED) && (bool)TerminalInfoInteger(TERMINAL_TRADE_ALLOWED)
 && (bool)MQLInfoInteger(MQL_TRADE_ALLOWED) && (bool)AccountInfoInteger(ACCOUNT_TRADE_ALLOWED)
 && (bool)AccountInfoInteger(ACCOUNT_TRADE_EXPERT);
}
bool Save(string tag,double value){
 ResetLastError();
 if(GlobalVariableSet(key+tag,value)==0){Print("State write error ",tag," ",GetLastError());return false;}
 return true;
}
bool Read(string tag,double &value){
 return GlobalVariableGet(key+tag,value) && MathIsValidNumber(value);
}
bool RiskGate(long today,double eq){
 if(eq<=0 || !MathIsValidNumber(eq))return false;
 if(!GlobalVariableCheck(key+"peak")){
  if(!Save("peak",eq))return false;
 }
 if(!Read("peak",peak) || peak<=0)return false;
 if(eq>peak){peak=eq;if(!Save("peak",peak))return false;}
 double day=0;
 if(GlobalVariableCheck(key+"day") && !Read("day",day))return false;
 if(day>today)return false;
 if(day<today){
  if(!Save("base",eq)||!Save("pause",0)||!Save("day",(double)today))return false;
  GlobalVariablesFlush();
 }
 double pause=0;
 if(!Read("base",baseEq)||baseEq<=0||!Read("pause",pause))return false;
 if(GlobalVariableCheck(key+"stop"))return false;
 if(eq<=peak*(1-PeakLossPct/100)){
  Save("stop",1);GlobalVariablesFlush();Print("Peak guard locked. Review account before reset.");return false;
 }
 if(pause!=0)return false;
 if(eq<=baseEq*(1-DailyLossPct/100)){
  Save("pause",1);GlobalVariablesFlush();Print("Daily guard locked.");return false;
 }
 return true;
}
bool RefreshStates(int j,datetime target,int slot){
 for(int t=0;t<12;t++){states[j][t][0]=8;states[j][t][1]=8;}
 MqlRates rates[];
 int n=CopyRates(sym[j],PERIOD_M5,target-12*86400,target,rates);
 if(n<500 || rates[n-1].time!=target || !SeriesInfoInteger(sym[j],PERIOD_M5,SERIES_SYNCHRONIZED))return false;
 Filter f={};
 datetime origin=target-slot*7200;
 int cursor=0,good=0;
 for(int i=0;i<n;i++){
  if(rates[i].close<=0 || rates[i].open<=0)return false;
  Advance(f,(long)rates[i].time,rates[i].close);
  if(rates[i].spread>0)good++;
  while(cursor<i && rates[cursor].time<=rates[i].time-86400){
   if(rates[cursor].spread>0)good--;
   cursor++;
  }
  long delta=rates[i].time+600-origin;
  if(delta<0 || delta%7200!=0 || good<60)continue;
  int t=(int)(delta/7200);
  if(t>slot || i+2>=n || rates[i+2].time!=rates[i].time+600)continue;
  for(int k=0;k<2;k++)states[j][t][k]=State(f,k,rates[i].close>rates[i].open);
 }
 return true;
}
bool Busy(string name){
 for(int i=PositionsTotal()-1;i>=0;i--)if(PositionGetSymbol(i)==name)return true;
 for(int i=OrdersTotal()-1;i>=0;i--)if(OrderGetTicket(i)>0 && OrderGetString(ORDER_SYMBOL)==name)return true;
 return false;
}
bool ExistingBlock(){
 for(int i=PositionsTotal()-1;i>=0;i--){
  if(PositionGetTicket(i)==0)return true;
  if(IsMine(PositionGetInteger(POSITION_MAGIC)))return true;
 }
 for(int j=OrdersTotal()-1;j>=0;j--){
  if(OrderGetTicket(j)==0 || IsMine(OrderGetInteger(ORDER_MAGIC)))return true;
 }
 return false;
}
void Manage(datetime now,bool flatten){
 for(int i=PositionsTotal()-1;i>=0;i--){
  ulong ticket=PositionGetTicket(i);if(ticket==0)continue;
  long magic=PositionGetInteger(POSITION_MAGIC);
  if(!IsMine(magic))continue;
  string name=PositionGetString(POSITION_SYMBOL);
  int minutes=0;
  for(int j=0;j<NE;j++)if(BASE+ex[j].id==magic && name==sym[ex[j].sym])minutes=ex[j].bars*5;
  if(minutes==0)continue;
  datetime opened=(datetime)PositionGetInteger(POSITION_TIME);
  bool broken=PositionGetDouble(POSITION_SL)<=0 || PositionGetDouble(POSITION_TP)<=0;
  if(!flatten && !broken && now<opened-opened%300+minutes*60)continue;
  if(!TradeOK()){Print("Cannot close: check Algo Trading #",ticket);continue;}
  broker.SetExpertMagicNumber((ulong)magic);
  broker.SetTypeFillingBySymbol(name);
  bool ok=broker.PositionClose(ticket,(ulong)MaxDeviationPoints);
  Print("Close #",ticket," ",ok," ",broker.ResultRetcode()," ",broker.ResultRetcodeDescription());
 }
}
bool Fresh(string name,datetime target,MqlTick &q){
 if(!SymbolInfoTick(name,q) || q.time<target || q.time>=target+45 || q.ask<q.bid || q.bid<=0)return false;
 long age=TimeTradeServer()-q.time;
 return age>=-2 && age<=5 && q.ask-q.bid<=0.0003*q.bid;
}
bool Permission();
bool SendLeg(int i,int side,datetime target,double eq){
 string name=sym[ex[i].sym];
 MqlTick q={};
 if(!Permission() || !TradeOK())return Reject(name,"permission");
 if(!Fresh(name,target,q))return Reject(name,"stale tick or spread >3bp");
 if(Busy(name))return Reject(name,"position/order exists");
 bool buy=side==1;
 long mode=SymbolInfoInteger(name,SYMBOL_TRADE_MODE);
 if(mode!=SYMBOL_TRADE_MODE_FULL && mode!=(buy?SYMBOL_TRADE_MODE_LONGONLY:SYMBOL_TRADE_MODE_SHORTONLY))return Reject(name,"symbol mode");
 long flags=SymbolInfoInteger(name,SYMBOL_ORDER_MODE);
 if((flags&SYMBOL_ORDER_MARKET)==0 || (flags&SYMBOL_ORDER_SL)==0 || (flags&SYMBOL_ORDER_TP)==0)return Reject(name,"SL/TP unavailable");
 int digits=(int)SymbolInfoInteger(name,SYMBOL_DIGITS);
 double tick=SymbolInfoDouble(name,SYMBOL_TRADE_TICK_SIZE),point=SymbolInfoDouble(name,SYMBOL_POINT);
 double step=SymbolInfoDouble(name,SYMBOL_VOLUME_STEP),vmin=SymbolInfoDouble(name,SYMBOL_VOLUME_MIN),vmax=SymbolInfoDouble(name,SYMBOL_VOLUME_MAX);
 if(tick<=0 || point<=0 || step<=0 || vmin<=0)return Reject(name,"contract parameters");
 double px=buy?q.ask:q.bid,sgn=buy?1.0:-1.0;
 double stop=NormalizeDouble(MathRound(px*(1-sgn*ex[i].sl/ex[i].leverage)/tick)*tick,digits);
 double limit=NormalizeDouble(MathRound(px*(1+sgn*ex[i].tp/ex[i].leverage)/tick)*tick,digits);
 double ref=buy?q.bid:q.ask;
 double gap=MathMax(tick,point*SymbolInfoInteger(name,SYMBOL_TRADE_STOPS_LEVEL));
 if(stop<=0 || limit<=0 || (ref-stop)*sgn<gap || (limit-ref)*sgn<gap)return Reject(name,"stop distance");
 ENUM_ORDER_TYPE kind=buy?ORDER_TYPE_BUY:ORDER_TYPE_SELL;
 double loss=0;
 if(!OrderCalcProfit(kind,name,vmin,px,stop,loss)||loss>=0||!MathIsValidNumber(loss))return Reject(name,"risk at minimum");
 double budget=eq*ExposureScale*ex[i].sl/4;
 double volume=NormalizeDouble(FloorLots(budget/(-loss)*vmin,step,vmin,vmax),8);
 if(volume<vmin || volume<=0){Print("BNI102 minimum lot ",name," min=",vmin," lossAtMin=",-loss," budget=",budget);return false;}
 if(!OrderCalcProfit(kind,name,volume,px,stop,loss)||loss>=0||-loss>budget+1e-6)return Reject(name,"risk budget");
 double margin=0;
 if(!OrderCalcMargin(kind,name,volume,px,margin) || margin<0 || margin>0.8*AccountInfoDouble(ACCOUNT_MARGIN_FREE))return Reject(name,"free margin");
 MqlTradeRequest req={};
 MqlTradeCheckResult chk={};
 MqlTradeResult res={};
 req.action=TRADE_ACTION_DEAL;req.symbol=name;req.type=kind;
 req.volume=volume;req.price=px;req.sl=stop;req.tp=limit;
 req.magic=(ulong)(BASE+ex[i].id);
 req.comment="BNI-"+IntegerToString(ex[i].id);
 req.deviation=(ulong)MaxDeviationPoints;
 long fill=SymbolInfoInteger(name,SYMBOL_FILLING_MODE);
 if((fill&SYMBOL_FILLING_FOK)!=0)req.type_filling=ORDER_FILLING_FOK;
 else if((fill&SYMBOL_FILLING_IOC)!=0)req.type_filling=ORDER_FILLING_IOC;
 else if(SymbolInfoInteger(name,SYMBOL_TRADE_EXEMODE)==SYMBOL_TRADE_EXECUTION_INSTANT ||
         SymbolInfoInteger(name,SYMBOL_TRADE_EXEMODE)==SYMBOL_TRADE_EXECUTION_REQUEST)req.type_filling=ORDER_FILLING_FOK;
 else return Reject(name,"filling mode");
 if(!OrderCheck(req,chk)||chk.margin_free<0){Print("OrderCheck ",name," ",chk.retcode," ",chk.comment);return false;}
 if(!Fresh(name,target,q) || (buy?q.ask:q.bid)!=px || Busy(name))return Reject(name,"quote changed");
 if(AccountInfoInteger(ACCOUNT_LOGIN)!=login || AccountInfoString(ACCOUNT_SERVER)!=server)return false;
 bool sent=OrderSend(req,res);
 Print("DEAL ",name," id=",ex[i].id," vol=",volume," sent=",sent," code=",res.retcode," deal=",res.deal," ",res.comment);
 if(!sent || (res.retcode!=TRADE_RETCODE_DONE && res.retcode!=TRADE_RETCODE_DONE_PARTIAL)){
  Print("Execution unconfirmed, no automatic resubmission.");return false;
 }
 return true;
}
int OnInit(){
 login=AccountInfoInteger(ACCOUNT_LOGIN);server=AccountInfoString(ACCOUNT_SERVER);
 if(Testing() && (TesterWinterUTC < -12 || TesterWinterUTC>14))return INIT_PARAMETERS_INCORRECT;
 if(!Testing() && (login<=0 || server==""))return INIT_FAILED;
 if(AccountInfoInteger(ACCOUNT_MARGIN_MODE)!=ACCOUNT_MARGIN_MODE_RETAIL_HEDGING){
  Print("Requires a hedging account.");return INIT_FAILED;
 }
 if(ExposureScale<=0 || ExposureScale>1 || DailyLossPct<=0 || PeakLossPct<=0 ||
    DailyLossPct>=100 || PeakLossPct>=100 || MaxDeviationPoints<0)return INIT_PARAMETERS_INCORRECT;
 LoadPolicy();
 Print("BNI102: 6 cash indices. Up to 3 simultaneous legs. Unused quarters of allocation stay in cash.");
 for(int j=0;j<NS;j++){
  if(sym[j]=="")return INIT_PARAMETERS_INCORRECT;
  for(int k=0;k<j;k++)if(sym[j]==sym[k])return INIT_PARAMETERS_INCORRECT;
  available[j]=SymbolSelect(sym[j],true);
  if(!available[j])Print("Missing symbol: ",sym[j]," ; entries disabled");
 }
 uint hash=0;
 for(int i=0;i<StringLen(server);i++)hash=hash*31+StringGetCharacter(server,i);
 string sharedKey="BN3."+IntegerToString(login)+"."+IntegerToString(hash)+".";
 key="BNI."+IntegerToString(login)+"."+IntegerToString(hash)+".";
 if(Testing()){
  key="BNI102.TEST.";
  GlobalVariablesDeleteAll(key);
  Print("BNI102 tester: winter=",TesterWinterUTC," US_DST=",TesterUseUS_DST," entries=",TesterEntries," scale=",ExposureScale," day=",DailyLossPct," peak=",PeakLossPct);
 }else{
 lockHandle=FileOpen(sharedKey+"lock",FILE_WRITE|FILE_BIN|FILE_COMMON);
 if(lockHandle==INVALID_HANDLE){Print("Lock unavailable. Only one instance allowed.");return INIT_FAILED;}
 }
 broker.SetAsyncMode(false);
 if(!EventSetTimer(1))return INIT_FAILED;
 Print("BlueNote Quants loaded. Exit management remains active while attached.");
 return INIT_SUCCEEDED;
}
void OnDeinit(const int reason){
 EventKillTimer();
 if(lockHandle!=INVALID_HANDLE)FileClose(lockHandle);
 Comment("");
}
bool Permission(){
 if(Testing())return TesterEntries;
 return EnableEntries && AuthorizedLogin==login &&
   (AccountInfoInteger(ACCOUNT_TRADE_MODE)==ACCOUNT_TRADE_MODE_DEMO ||
    (AccountInfoInteger(ACCOUNT_TRADE_MODE)==ACCOUNT_TRADE_MODE_REAL && AllowRealAccount));
}
void OnTimer(){
 if(AccountInfoInteger(ACCOUNT_LOGIN)!=login || AccountInfoString(ACCOUNT_SERVER)!=server ||
    (!Testing() && !TerminalInfoInteger(TERMINAL_CONNECTED)))return;
 datetime now=TimeTradeServer(),utc=UTCFor(now);
 if(now<=0 || utc<=0)return;
 datetime japan=utc+32400;
 MqlDateTime dt={};TimeToStruct(japan,dt);
 long today=(long)japan/86400;
 double eq=AccountInfoDouble(ACCOUNT_EQUITY);
 bool gate=RiskGate(today,eq);
 if(now-lastSweep>=3 || now<lastSweep){
  Manage(now,!gate);lastSweep=now;
 }
 bool permit=Permission();
 string missing="";
 for(int j=0;j<NS;j++)if(!available[j])missing+=sym[j]+" ";
 long offset=(long)MathRound((double)(now-utc)/3600.0)*3600;
 bool clockOK=MathAbs((double)(now-utc-offset))<=5 && MathAbs((double)(now-TimeCurrent()))<=10;
 bool ready=permit && gate && TradeOK() && missing=="" && clockOK;
 if(!Testing())Comment("BlueNote Quants 1.02 | ",ready?"ORDERS ENABLED":"NO NEW ORDERS",
   "\nJST ",TimeToString(japan,TIME_DATE|TIME_SECONDS)," | risk ",gate?"OK":"LOCK",
   "\nPermission ",permit," trading ",TradeOK()," clock ",clockOK," scale ",DoubleToString(ExposureScale,2),
   "\nMissing: ",missing,"\nState ",key);
 if(dt.day_of_week==0 || dt.day_of_week==6 || dt.hour%2!=0 || dt.min!=5 || dt.sec<2 || dt.sec>=45)return;
 datetime target=(datetime)((long)utc-dt.sec+offset);
 static datetime lastBlock=0;
 if(!ready || target%300!=0 || ExistingBlock()){
  if(Diagnostic() && lastBlock!=target){
   Print("BNI102 BLOCK server=",TimeToString(target)," JST=",TimeToString(japan)," clock=",clockOK," permission=",permit," gate=",gate," missing=",missing," existing=",ExistingBlock());
   lastBlock=target;
  }
  return;
 }
 double done=0;
 if(GlobalVariableCheck(key+"slot") && (!Read("slot",done) || done>=(double)(utc-dt.sec)))return;
 int slot=dt.hour/2;
 bool valid[NS];ArrayInitialize(valid,false);
 bool pending=false;
 for(int i=0;i<NE;i++){
  if((ex[i].slots&(1<<slot))==0)continue;
  int j=ex[i].sym;
  MqlTick q={};
  if(!SymbolInfoTick(sym[j],q) || q.time<target){pending=true;continue;}
  valid[j]=RefreshStates(j,target,slot);
  if(!valid[j])pending=true;
 }
 if(pending && dt.sec<12)return;
 if(!Save("slot",(double)(utc-dt.sec)))return;
 GlobalVariablesFlush();
 if(Diagnostic())Print("BNI102 SLOT server=",TimeToString(target)," JST=",TimeToString(japan)," UTCshift=",offset/3600," equity=",eq);
 int orders=0;
 for(int i=0;i<NE;i++){
  if((ex[i].slots&(1<<slot))==0)continue;
  if(!valid[ex[i].sym]){Reject(sym[ex[i].sym],"no quote or history");continue;}
  int side=Decide(i,slot);
  if(Diagnostic())Print("BNI102 DECISION id=",ex[i].id," symbol=",sym[ex[i].sym]," state=",states[ex[i].sym][slot][ex[i].fast]," side=",side);
  if(side==0)continue;
  if(!RiskGate(today,AccountInfoDouble(ACCOUNT_EQUITY)))break;
  if(SendLeg(i,side,target,eq))orders++;
 }
 Print("Slot JST ",slot*2,":05 confirmed entries=",orders);
}
