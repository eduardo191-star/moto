.class public interface abstract Landroid/adservices/common/IGetAdServicesUserChoicesCallback;
.super Ljava/lang/Object;
.source "IGetAdServicesUserChoicesCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/adservices/common/IGetAdServicesUserChoicesCallback$Stub;,
        Landroid/adservices/common/IGetAdServicesUserChoicesCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.adservices.common.IGetAdServicesUserChoicesCallback"


# virtual methods
.method public abstract blacklist onFailure(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onSuccess(Landroid/adservices/common/AdServicesUserChoicesResponse;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
