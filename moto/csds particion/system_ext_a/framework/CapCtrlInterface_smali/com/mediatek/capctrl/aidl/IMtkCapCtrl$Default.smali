.class public Lcom/mediatek/capctrl/aidl/IMtkCapCtrl$Default;
.super Ljava/lang/Object;
.source "IMtkCapCtrl.java"

# interfaces
.implements Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/capctrl/aidl/IMtkCapCtrl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abortCertificate()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    const/4 v0, 0x0

    return v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 30
    const/4 v0, 0x0

    return-object v0
.end method

.method public enableCapabaility(Ljava/lang/String;I)I
    .registers 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "toActive"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    const/4 v0, 0x0

    return v0
.end method

.method public routeAuthMessage([B)Lcom/mediatek/capctrl/aidl/AuthResponse;
    .registers 3
    .param p1, "msg"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    const/4 v0, 0x0

    return-object v0
.end method

.method public routeCertificate([B[B)Lcom/mediatek/capctrl/aidl/CertResponse;
    .registers 4
    .param p1, "cert"    # [B
    .param p2, "msg"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 14
    const/4 v0, 0x0

    return-object v0
.end method
