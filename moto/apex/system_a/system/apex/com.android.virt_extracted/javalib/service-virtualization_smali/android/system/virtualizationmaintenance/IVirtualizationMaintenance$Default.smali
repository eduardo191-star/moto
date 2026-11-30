.class public Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Default;
.super Ljava/lang/Object;
.source "IVirtualizationMaintenance.java"

# interfaces
.implements Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public appRemoved(II)V
    .registers 3
    .param p1, "userId"    # I
    .param p2, "appId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 19
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 41
    const/4 v0, 0x0

    return-object v0
.end method

.method public performReconciliation(Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;)V
    .registers 2
    .param p1, "callback"    # Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 38
    return-void
.end method

.method public userRemoved(I)V
    .registers 2
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method
