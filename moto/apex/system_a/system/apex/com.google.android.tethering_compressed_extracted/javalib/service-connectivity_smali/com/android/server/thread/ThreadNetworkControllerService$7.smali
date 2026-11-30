.class Lcom/android/server/thread/ThreadNetworkControllerService$7;
.super Lcom/android/server/thread/openthread/IOtOutputReceiver$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;->newOtOutputReceiver(Lcom/android/server/thread/OutputReceiverWrapper;)Lcom/android/server/thread/openthread/IOtOutputReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$receiver:Lcom/android/server/thread/OutputReceiverWrapper;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/OutputReceiverWrapper;)V
    .registers 3

    .line 1302
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$7;->val$receiver:Lcom/android/server/thread/OutputReceiverWrapper;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/IOtOutputReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    .line 1310
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$7;->val$receiver:Lcom/android/server/thread/OutputReceiverWrapper;

    invoke-virtual {p0}, Lcom/android/server/thread/OutputReceiverWrapper;->onComplete()V

    return-void
.end method

.method public onError(ILjava/lang/String;)V
    .registers 4

    .line 1315
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$7;->val$receiver:Lcom/android/server/thread/OutputReceiverWrapper;

    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smotErrorToAndroidError(I)I

    move-result p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/thread/OutputReceiverWrapper;->onError(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onOutput(Ljava/lang/String;)V
    .registers 2

    .line 1305
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$7;->val$receiver:Lcom/android/server/thread/OutputReceiverWrapper;

    invoke-virtual {p0, p1}, Lcom/android/server/thread/OutputReceiverWrapper;->onOutput(Ljava/lang/String;)V

    return-void
.end method
