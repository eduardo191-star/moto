.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkProviderInfo"
.end annotation


# instance fields
.field private final mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field public final messenger:Landroid/os/Messenger;

.field public final name:Ljava/lang/String;

.field public final providerId:I


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/os/Messenger;ILandroid/os/IBinder$DeathRecipient;)V
    .registers 5

    .line 8451
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8452
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->name:Ljava/lang/String;

    .line 8453
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->messenger:Landroid/os/Messenger;

    .line 8454
    iput p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->providerId:I

    .line 8455
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    if-eqz p4, :cond_e

    return-void

    .line 8458
    :cond_e
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Must pass a deathRecipient"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method


# virtual methods
.method connect(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 8464
    :try_start_0
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->messenger:Landroid/os/Messenger;

    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    .line 8466
    :catch_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {p0}, Landroid/os/IBinder$DeathRecipient;->binderDied()V

    return-void
.end method
