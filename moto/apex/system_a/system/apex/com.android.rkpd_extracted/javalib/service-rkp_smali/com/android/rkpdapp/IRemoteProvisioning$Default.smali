.class public Lcom/android/rkpdapp/IRemoteProvisioning$Default;
.super Ljava/lang/Object;
.source "IRemoteProvisioning.java"

# interfaces
.implements Lcom/android/rkpdapp/IRemoteProvisioning;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/IRemoteProvisioning;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 64
    const/4 v0, 0x0

    return-object v0
.end method

.method public cancelGetRegistration(Lcom/android/rkpdapp/IGetRegistrationCallback;)V
    .registers 2
    .param p1, "callback"    # Lcom/android/rkpdapp/IGetRegistrationCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 61
    return-void
.end method

.method public getRegistration(ILjava/lang/String;Lcom/android/rkpdapp/IGetRegistrationCallback;)V
    .registers 4
    .param p1, "callerUid"    # I
    .param p2, "irpcName"    # Ljava/lang/String;
    .param p3, "callback"    # Lcom/android/rkpdapp/IGetRegistrationCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    return-void
.end method
