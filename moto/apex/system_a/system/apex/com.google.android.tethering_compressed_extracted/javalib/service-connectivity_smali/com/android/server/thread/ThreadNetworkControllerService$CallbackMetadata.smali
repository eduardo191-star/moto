.class final Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;
.super Ljava/lang/Object;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CallbackMetadata"
.end annotation


# static fields
.field private static gId:J


# instance fields
.field final deathRecipient:Landroid/os/IBinder$DeathRecipient;

.field final hasThreadPrivilegedPermission:Z

.field final id:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/os/IBinder$DeathRecipient;Z)V
    .registers 5

    .line 1782
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1783
    invoke-static {}, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->allocId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->id:J

    .line 1784
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->deathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 1785
    iput-boolean p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->hasThreadPrivilegedPermission:Z

    return-void
.end method

.method private static allocId()J
    .registers 4

    .line 1789
    sget-wide v0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->gId:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    const-wide/16 v0, 0x0

    .line 1790
    sput-wide v0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->gId:J

    .line 1792
    :cond_f
    sget-wide v0, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->gId:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/android/server/thread/ThreadNetworkControllerService$CallbackMetadata;->gId:J

    return-wide v0
.end method
