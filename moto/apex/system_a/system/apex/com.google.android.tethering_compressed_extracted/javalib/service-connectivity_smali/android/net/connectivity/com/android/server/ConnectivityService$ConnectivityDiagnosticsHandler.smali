.class Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;
.super Landroid/os/Handler;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ConnectivityDiagnosticsHandler"
.end annotation


# static fields
.field private static final CMD_SEND_CONNECTIVITY_REPORT:I = 0x3

.field private static final EVENT_DATA_STALL_SUSPECTED:I = 0x4

.field private static final EVENT_NETWORK_CONNECTIVITY_REPORTED:I = 0x5

.field private static final EVENT_REGISTER_CONNECTIVITY_DIAGNOSTICS_CALLBACK:I = 0x1

.field private static final EVENT_UNREGISTER_CONNECTIVITY_DIAGNOSTICS_CALLBACK:I = 0x2


# instance fields
.field private final mTag:Ljava/lang/String;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Looper;)V
    .registers 3

    .line 14132
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 14133
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 14086
    const-class p1, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->mTag:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/ConnectivityService-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 10

    .line 14138
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6f

    const/4 v1, 0x2

    if-eq v0, v1, :cond_63

    const/4 v1, 0x3

    if-eq v0, v1, :cond_55

    const/4 v1, 0x4

    if-eq v0, v1, :cond_31

    const/4 v1, 0x5

    if-eq v0, v1, :cond_27

    .line 14170
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized event in ConnectivityDiagnostics: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 14166
    :cond_27
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetworkConnectivityReported(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$ReportedNetworkConnectivityInfo;)V

    return-void

    .line 14157
    :cond_31
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetNetworkAgentInfoForNetId(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v3

    .line 14158
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    if-nez v3, :cond_40

    return-void

    .line 14162
    :cond_40
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget v6, p1, Landroid/os/Message;->arg1:I

    iget-object p0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v7, p0

    check-cast v7, Landroid/os/PersistableBundle;

    invoke-static/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleDataStallSuspected(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;JILandroid/os/PersistableBundle;)V

    return-void

    .line 14150
    :cond_55
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;

    .line 14153
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;->-$$Nest$fgetmExtras(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;)Landroid/os/PersistableBundle;

    move-result-object v0

    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetworkTestedWithExtras(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityReportEvent;Landroid/os/PersistableBundle;)V

    return-void

    .line 14145
    :cond_63
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/IConnectivityDiagnosticsCallback;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleUnregisterConnectivityDiagnosticsCallback(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/IConnectivityDiagnosticsCallback;I)V

    return-void

    .line 14140
    :cond_6f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleRegisterConnectivityDiagnosticsCallback(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;)V

    return-void
.end method
