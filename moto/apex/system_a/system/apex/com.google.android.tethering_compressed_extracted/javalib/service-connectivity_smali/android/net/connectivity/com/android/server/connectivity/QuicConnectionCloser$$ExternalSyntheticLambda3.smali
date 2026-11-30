.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iput-wide p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda3;->f$1:J

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->$r8$lambda$g79EY-gggDmrKjDYI4TGRIlE7g8(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;J)V

    return-void
.end method
