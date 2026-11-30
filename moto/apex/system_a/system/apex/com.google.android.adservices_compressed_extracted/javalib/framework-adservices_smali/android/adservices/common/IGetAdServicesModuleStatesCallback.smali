.class public interface abstract Landroid/adservices/common/IGetAdServicesModuleStatesCallback;
.super Ljava/lang/Object;
.source "IGetAdServicesModuleStatesCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/adservices/common/IGetAdServicesModuleStatesCallback$Stub;,
        Landroid/adservices/common/IGetAdServicesModuleStatesCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.adservices.common.IGetAdServicesModuleStatesCallback"


# virtual methods
.method public abstract blacklist onFailure(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onSuccess(Landroid/adservices/common/AdServicesModuleStatesResponse;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
