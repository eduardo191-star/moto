.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    check-cast p1, Landroid/util/SparseIntArray;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->$r8$lambda$iWPUS7jXh0xHxRSatqLJ0cAAUyY(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/util/SparseIntArray;)V

    return-void
.end method
