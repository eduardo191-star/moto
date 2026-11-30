.class public interface abstract Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;
.super Ljava/lang/Object;
.source "IMtkCapCtrl.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Stub;,
        Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.mediatek.capctrl.aidl.IMtkCapCtrl"


# virtual methods
.method public abstract abortCertificate()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract enableCapabaility(Ljava/lang/String;I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract routeAuthMessage([B)Lcom/mediatek/capctrl/aidl/AuthResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract routeCertificate([B[B)Lcom/mediatek/capctrl/aidl/CertResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
