.class public interface abstract Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance;
.super Ljava/lang/Object;
.source "IVirtualizationMaintenance.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Stub;,
        Landroid/system/virtualizationmaintenance/IVirtualizationMaintenance$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.system.virtualizationmaintenance.IVirtualizationMaintenance"


# virtual methods
.method public abstract appRemoved(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract performReconciliation(Landroid/system/virtualizationmaintenance/IVirtualizationReconciliationCallback;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract userRemoved(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
