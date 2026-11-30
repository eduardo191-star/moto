.class Lcom/android/server/devicelock/DeviceLockServiceImpl$7;
.super Ljava/lang/Object;
.source "DeviceLockServiceImpl.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceId(Landroid/devicelock/IGetDeviceIdCallback;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/lang/String;",
        "Ljava/lang/Exception;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

.field final synthetic val$callback:Landroid/devicelock/IGetDeviceIdCallback;

.field final synthetic val$imeiList:Ljava/util/List;

.field final synthetic val$meidList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/util/List;Landroid/devicelock/IGetDeviceIdCallback;Ljava/util/List;)V
    .registers 5
    .param p1, "this$0"    # Lcom/android/server/devicelock/DeviceLockServiceImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 605
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$meidList:Ljava/util/List;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$callback:Landroid/devicelock/IGetDeviceIdCallback;

    iput-object p4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$imeiList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Exception;)V
    .registers 5
    .param p1, "ex"    # Ljava/lang/Exception;

    .line 631
    const-string v0, "Exception: "

    const-string v1, "DeviceLockServiceImpl"

    invoke-static {v1, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 633
    :try_start_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$callback:Landroid/devicelock/IGetDeviceIdCallback;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    invoke-static {v2, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$mgetParcelableException(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/lang/Exception;)Landroid/devicelock/ParcelableException;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/devicelock/IGetDeviceIdCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_12} :catch_13

    .line 638
    goto :goto_19

    .line 634
    :catch_13
    move-exception v0

    .line 635
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "getDeviceId() - Unable to send error to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 639
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_19
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 605
    check-cast p1, Ljava/lang/Exception;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->onError(Ljava/lang/Exception;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 605
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->onResult(Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/String;)V
    .registers 6
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 608
    const-string v0, "Get Device ID "

    const-string v1, "DeviceLockServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    :try_start_7
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$meidList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 611
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$callback:Landroid/devicelock/IGetDeviceIdCallback;

    const/4 v2, 0x1

    invoke-interface {v0, v2, p1}, Landroid/devicelock/IGetDeviceIdCallback;->onDeviceIdReceived(ILjava/lang/String;)V

    .line 612
    return-void

    .line 614
    :cond_16
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$imeiList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 615
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$callback:Landroid/devicelock/IGetDeviceIdCallback;

    const/4 v2, 0x0

    invoke-interface {v0, v2, p1}, Landroid/devicelock/IGetDeviceIdCallback;->onDeviceIdReceived(ILjava/lang/String;)V

    .line 616
    return-void

    .line 623
    :cond_25
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;->val$callback:Landroid/devicelock/IGetDeviceIdCallback;

    new-instance v2, Landroid/devicelock/ParcelableException;

    const-string v3, "Unable to get device id"

    invoke-direct {v2, v3}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Landroid/devicelock/IGetDeviceIdCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_31} :catch_32

    .line 626
    goto :goto_38

    .line 624
    :catch_32
    move-exception v0

    .line 625
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "getDeviceId() - Unable to send result to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 627
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_38
    return-void
.end method
