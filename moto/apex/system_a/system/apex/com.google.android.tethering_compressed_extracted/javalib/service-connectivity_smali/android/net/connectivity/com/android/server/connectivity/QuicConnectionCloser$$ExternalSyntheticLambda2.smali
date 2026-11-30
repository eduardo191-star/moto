.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

.field public final synthetic f$1:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda2;->f$1:Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;->$r8$lambda$vpEyqNU7CGTl3-YKRPavKNh8jgY(Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$QuicConnectionCloseInfo;)V

    return-void
.end method
