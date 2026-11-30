.class Lcom/android/server/thread/ThreadNetworkControllerService$5;
.super Lcom/android/server/thread/openthread/IOtStatusReceiver$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Lcom/android/server/thread/OperationReceiverWrapper;)Lcom/android/server/thread/openthread/IOtStatusReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$receiver:Lcom/android/server/thread/OperationReceiverWrapper;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/OperationReceiverWrapper;)V
    .registers 3

    .line 1272
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$5;->val$receiver:Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/IOtStatusReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 4

    .line 1280
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$5;->val$receiver:Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smotErrorToAndroidError(I)I

    move-result p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/thread/OperationReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 1275
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$5;->val$receiver:Lcom/android/server/thread/OperationReceiverWrapper;

    invoke-virtual {p0}, Lcom/android/server/thread/OperationReceiverWrapper;->onSuccess()V

    return-void
.end method
