.class public interface abstract Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;
.super Ljava/lang/Object;
.source "IVirtualizationReconciliationCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Stub;,
        Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.system.virtualizationmaintenance.IVirtualizationReconciliationCallback"

.field public static final ERROR_STOP_REQUESTED:I = 0x1


# virtual methods
.method public abstract doAppsExist(I[I)[Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract doUsersExist([I)[Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
