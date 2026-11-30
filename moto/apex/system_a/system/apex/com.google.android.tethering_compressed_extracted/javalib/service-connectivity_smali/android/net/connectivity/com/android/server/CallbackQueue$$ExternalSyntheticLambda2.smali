.class public final synthetic Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/CallbackQueue$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/CallbackQueue;->$r8$lambda$wfPErH3XnuXRD8WvJ7xWfK0Z_L0(Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;I)V

    return-void
.end method
