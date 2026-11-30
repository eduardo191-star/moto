.class final Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DeviceLockServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DeviceLockClearReceiver"
.end annotation


# static fields
.field static final ACTION_CLEAR:Ljava/lang/String; = "com.android.devicelock.intent.action.CLEAR"

.field static final CLEAR_FAILED:I = 0x1

.field static final CLEAR_SUCCEEDED:I


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 140
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 147
    const-string v0, "DeviceLockServiceImpl"

    const-string v1, "Received request to clear device"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-virtual {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;->abortBroadcast()V

    .line 153
    invoke-virtual {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;->getSendingUser()Landroid/os/UserHandle;

    move-result-object v0

    .line 155
    .local v0, "userHandle":Landroid/os/UserHandle;
    invoke-virtual {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v1

    .line 157
    .local v1, "pendingResult":Landroid/content/BroadcastReceiver$PendingResult;
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    invoke-static {v2, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$mgetDeviceLockControllerConnector(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v2

    new-instance v3, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;

    invoke-direct {v3, p0, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver$1;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V

    invoke-interface {v2, v3}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->clearDeviceRestrictions(Landroid/os/OutcomeReceiver;)V

    .line 180
    return-void
.end method
