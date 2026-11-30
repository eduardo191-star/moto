.class public Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Default;
.super Ljava/lang/Object;
.source "IVirtualizationReconciliationCallback.java"

# interfaces
.implements Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 35
    const/4 v0, 0x0

    return-object v0
.end method

.method public doAppsExist(I[I)[Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "appIds"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 31
    const/4 v0, 0x0

    return-object v0
.end method

.method public doUsersExist([I)[Z
    .registers 3
    .param p1, "userIds"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    const/4 v0, 0x0

    return-object v0
.end method
