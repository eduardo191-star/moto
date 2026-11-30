.class Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;
.super Ljava/lang/Object;
.source "ConnectivityService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ConnectivityDiagnosticsCallbackInfo"
.end annotation


# instance fields
.field private final mCallingPackageName:Ljava/lang/String;

.field private final mCb:Landroid/net/IConnectivityDiagnosticsCallback;

.field private final mRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallingPackageName(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mCallingPackageName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;)Landroid/net/IConnectivityDiagnosticsCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mCb:Landroid/net/IConnectivityDiagnosticsCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestInfo(Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    return-object p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/IConnectivityDiagnosticsCallback;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Ljava/lang/String;)V
    .registers 5

    .line 14187
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14188
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mCb:Landroid/net/IConnectivityDiagnosticsCallback;

    .line 14189
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mRequestInfo:Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    .line 14190
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mCallingPackageName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 2

    .line 14195
    const-string v0, "ConnectivityDiagnosticsCallback IBinder died."

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 14196
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$ConnectivityDiagnosticsCallbackInfo;->mCb:Landroid/net/IConnectivityDiagnosticsCallback;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->unregisterConnectivityDiagnosticsCallback(Landroid/net/IConnectivityDiagnosticsCallback;)V

    return-void
.end method
