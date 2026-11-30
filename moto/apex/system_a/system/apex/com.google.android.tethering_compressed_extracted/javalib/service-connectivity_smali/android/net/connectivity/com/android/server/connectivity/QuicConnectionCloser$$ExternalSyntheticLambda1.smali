.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;->start()Z

    return-void
.end method
