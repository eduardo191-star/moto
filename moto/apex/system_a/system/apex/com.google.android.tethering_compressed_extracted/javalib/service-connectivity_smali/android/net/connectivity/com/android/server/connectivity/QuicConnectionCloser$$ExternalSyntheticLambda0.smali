.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

.field public final synthetic f$1:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/os/Handler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;->f$1:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda0;->f$1:Landroid/os/Handler;

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->$r8$lambda$CbplxEV0151tbAtibCGbhupPK3M(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method
