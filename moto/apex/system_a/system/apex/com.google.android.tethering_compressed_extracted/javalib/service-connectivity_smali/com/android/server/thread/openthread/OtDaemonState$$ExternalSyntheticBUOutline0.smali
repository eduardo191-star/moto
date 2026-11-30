.class public final synthetic Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static synthetic m()V
    .registers 2

    .line 0
    new-instance v0, Landroid/os/BadParcelableException;

    const-string v1, "Overflow in the size of parcelable"

    invoke-direct {v0, v1}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
