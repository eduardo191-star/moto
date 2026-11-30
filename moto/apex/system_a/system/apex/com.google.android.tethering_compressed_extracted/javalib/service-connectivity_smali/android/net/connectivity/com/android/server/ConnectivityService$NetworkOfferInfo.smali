.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;
.super Ljava/lang/Object;
.source "ConnectivityService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkOfferInfo"
.end annotation


# instance fields
.field public final offer:Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$-gJF7P9XfDzk-EVDCvsdVpggUoY(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;)V
    .registers 3

    .line 10294
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10295
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;->offer:Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 3

    .line 10300
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleUnregisterNetworkOffer(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;Z)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 10300
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
