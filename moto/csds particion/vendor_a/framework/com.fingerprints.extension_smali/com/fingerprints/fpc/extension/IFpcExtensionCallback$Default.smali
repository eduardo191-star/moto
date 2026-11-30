.class public Lcom/fingerprints/fpc/extension/IFpcExtensionCallback$Default;
.super Ljava/lang/Object;
.source "IFpcExtensionCallback.java"

# interfaces
.implements Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/fpc/extension/IFpcExtensionCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 31
    const/4 v0, 0x0

    return-object v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 27
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 23
    const/4 v0, 0x0

    return v0
.end method

.method public onRequestCallback(I[B[B)V
    .registers 4
    .param p1, "requestId"    # I
    .param p2, "result1"    # [B
    .param p3, "result2"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    return-void
.end method
