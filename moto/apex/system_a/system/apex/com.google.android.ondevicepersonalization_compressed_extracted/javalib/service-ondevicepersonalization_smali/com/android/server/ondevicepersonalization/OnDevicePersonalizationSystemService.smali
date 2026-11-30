.class public Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;
.super Landroid/ondevicepersonalization/IOnDevicePersonalizationSystemService$Stub;
.source "OnDevicePersonalizationSystemService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ondevicepersonalization"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 38
    invoke-direct {p0}, Landroid/ondevicepersonalization/IOnDevicePersonalizationSystemService$Stub;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;->mContext:Landroid/content/Context;

    .line 40
    return-void
.end method


# virtual methods
.method public onRequest(Landroid/os/Bundle;Landroid/ondevicepersonalization/IOnDevicePersonalizationSystemServiceCallback;)V
    .registers 6
    .param p1, "bundle"    # Landroid/os/Bundle;
    .param p2, "callback"    # Landroid/ondevicepersonalization/IOnDevicePersonalizationSystemServiceCallback;

    .line 46
    :try_start_0
    sget-object v0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-interface {p2, v0}, Landroid/ondevicepersonalization/IOnDevicePersonalizationSystemServiceCallback;->onResult(Landroid/os/Bundle;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 49
    goto :goto_e

    .line 47
    :catch_6
    move-exception v0

    .line 48
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "ondevicepersonalization"

    const-string v2, "Callback error"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method
