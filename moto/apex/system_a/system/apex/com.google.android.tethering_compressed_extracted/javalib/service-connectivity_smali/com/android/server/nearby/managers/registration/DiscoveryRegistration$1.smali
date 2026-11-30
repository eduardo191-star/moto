.class Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;
.super Ljava/lang/Object;
.source "DiscoveryRegistration.java"

# interfaces
.implements Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportResult(ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$device:Landroid/nearby/NearbyDeviceParcelable;

.field final synthetic val$result:I

.field final synthetic val$successReportCallback:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;ILandroid/nearby/NearbyDeviceParcelable;Ljava/lang/Runnable;)V
    .registers 5

    .line 261
    iput p2, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$result:I

    iput-object p3, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$device:Landroid/nearby/NearbyDeviceParcelable;

    iput-object p4, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$successReportCallback:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Z)V
    .registers 2

    if-eqz p1, :cond_10

    .line 281
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$successReportCallback:Ljava/lang/Runnable;

    if-eqz p0, :cond_10

    .line 282
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 283
    const-string p0, "NearbyService"

    const-string p1, "Successfully delivered result to caller."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    return-void
.end method

.method public operate(Landroid/nearby/IScanListener;)V
    .registers 4

    .line 265
    iget v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$result:I

    if-eqz v0, :cond_17

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    return-void

    .line 273
    :cond_b
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$device:Landroid/nearby/NearbyDeviceParcelable;

    invoke-interface {p1, p0}, Landroid/nearby/IScanListener;->onLost(Landroid/nearby/NearbyDeviceParcelable;)V

    return-void

    .line 270
    :cond_11
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$device:Landroid/nearby/NearbyDeviceParcelable;

    invoke-interface {p1, p0}, Landroid/nearby/IScanListener;->onUpdated(Landroid/nearby/NearbyDeviceParcelable;)V

    return-void

    .line 267
    :cond_17
    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->val$device:Landroid/nearby/NearbyDeviceParcelable;

    invoke-interface {p1, p0}, Landroid/nearby/IScanListener;->onDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V

    return-void
.end method

.method public bridge synthetic operate(Ljava/lang/Object;)V
    .registers 2

    .line 261
    check-cast p1, Landroid/nearby/IScanListener;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$1;->operate(Landroid/nearby/IScanListener;)V

    return-void
.end method
