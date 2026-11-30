.class public Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;
.super Ljava/lang/Object;
.source "AutomaticOnOffKeepaliveTracker.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AutomaticOnOffKeepalive"
.end annotation


# instance fields
.field private final mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mAutomaticOnOffState:I

.field private final mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

.field private final mFd:Ljava/io/FileDescriptor;

.field private final mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

.field private final mUnderpinnedNetwork:Landroid/net/Network;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;


# direct methods
.method public static synthetic $r8$lambda$9b-XW0RiPyat31jnjJrkt_QppJ8(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->lambda$new$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$gCm0fa1fN8fGQ1_fjKLgh4c4QPY(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->lambda$new$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hMMme4_weME4JZtjoaUlRqBDK4w(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->lambda$binderDied$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAlarmListener(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/app/AlarmManager$OnAlarmListener;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAutomaticOnOffState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallback(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFd(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Ljava/io/FileDescriptor;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mFd:Ljava/io/FileDescriptor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKi(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAutomaticOnOffState(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAutomaticOnOffState:I

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;ZLandroid/net/Network;)V
    .registers 5

    .line 213
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p2

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    .line 215
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    .line 216
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mUnderpinnedNetwork:Landroid/net/Network;

    .line 219
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/BinderUtils;->withCleanCallingIdentity(Landroid/net/connectivity/com/android/net/module/util/BinderUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p3, :cond_3c

    if-eqz p1, :cond_3c

    const/4 p1, 0x0

    .line 223
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAutomaticOnOffState:I

    .line 224
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;

    if-eqz p1, :cond_35

    .line 228
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    goto :goto_42

    .line 225
    :cond_35
    const-string p0, "fd can\'t be null with automatic on/off keepalives"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_3c
    const/4 p1, 0x2

    .line 232
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAutomaticOnOffState:I

    const/4 p1, 0x0

    .line 233
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAlarmListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 239
    :goto_42
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->mFd:Ljava/io/FileDescriptor;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->dupFd(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mFd:Ljava/io/FileDescriptor;

    return-void
.end method

.method private dupFd(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;
    .registers 3

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 245
    :cond_4
    :try_start_4
    invoke-static {p1}, Landroid/system/Os;->dup(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;

    move-result-object p0
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 247
    const-string p1, "AutomaticOnOffKeepaliveTracker"

    const-string v0, "Cannot dup fd: "

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 248
    new-instance p1, Landroid/net/SocketKeepalive$InvalidSocketException;

    const/16 v0, -0x19

    invoke-direct {p1, v0, p0}, Landroid/net/SocketKeepalive$InvalidSocketException;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method

.method private getAutomaticOnOffStateName(I)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_26

    const/4 p0, 0x1

    if-eq p1, p0, :cond_23

    const/4 p0, 0x2

    if-eq p1, p0, :cond_20

    .line 292
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Get unexpected state:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AutomaticOnOffKeepaliveTracker"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 290
    :cond_20
    const-string p0, "STATE_ALWAYS_ON"

    return-object p0

    .line 288
    :cond_23
    const-string p0, "STATE_SUSPENDED"

    return-object p0

    .line 286
    :cond_26
    const-string p0, "STATE_ENABLED"

    return-object p0
.end method

.method private synthetic lambda$binderDied$2()V
    .registers 2

    .line 273
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->-$$Nest$mcleanupAutoOnOffKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    return-void
.end method

.method private synthetic lambda$new$0()Ljava/lang/Boolean;
    .registers 2

    .line 220
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->-$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;

    move-result-object p0

    const-string v0, "automatic_on_off_keepalive_disable_flag"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$Dependencies;->isTetheringFeatureNotChickenedOut(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$new$1()V
    .registers 3

    .line 228
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    .line 229
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    const/16 v1, 0x7d1

    .line 228
    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 230
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 272
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->-$$Nest$fgetmEventLog(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/net/connectivity/android/util/LocalLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Binder died : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 273
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public close()V
    .registers 1

    .line 280
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mFd:Ljava/io/FileDescriptor;

    invoke-static {p0}, Landroid/os/FileUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    return-void
.end method

.method public getCallback()Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;
    .registers 1

    .line 254
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mCallback:Landroid/net/connectivity/android/net/ISocketKeepaliveCallback;

    return-object p0
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 258
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method public getUnderpinnedNetwork()Landroid/net/Network;
    .registers 1

    .line 263
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mUnderpinnedNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public match(Landroid/net/Network;I)Z
    .registers 4

    .line 267
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getNai()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;->getSlot()I

    move-result p0

    if-ne p0, p2, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AutomaticOnOffKeepalive [ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mKi:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAutomaticOnOffState:I

    .line 313
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getAutomaticOnOffStateName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public withKeepaliveInfo(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;
    .registers 6

    .line 303
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mAutomaticOnOffState:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->mUnderpinnedNetwork:Landroid/net/Network;

    invoke-direct {v0, v1, p1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveTracker$KeepaliveInfo;ZLandroid/net/Network;)V

    return-object v0
.end method
