.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;->f$1:Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda4;->f$1:Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->$r8$lambda$2d5c3L9m-A9VODcSVf5iUzPd-5k(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method
