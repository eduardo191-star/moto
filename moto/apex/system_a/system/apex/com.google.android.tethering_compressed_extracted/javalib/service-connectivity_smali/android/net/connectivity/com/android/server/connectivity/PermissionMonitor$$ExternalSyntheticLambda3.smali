.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda3;->f$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasRestrictedNetworksPermission(I)Z

    move-result p0

    return p0
.end method
