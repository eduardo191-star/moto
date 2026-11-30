.class Lcom/android/server/thread/ThreadNetworkControllerService$6;
.super Lcom/android/server/thread/openthread/IOtStatusReceiver$Stub;
.source "ThreadNetworkControllerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkControllerService;->newOtStatusReceiver(Landroid/os/OutcomeReceiver;)Lcom/android/server/thread/openthread/IOtStatusReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$receiver:Landroid/os/OutcomeReceiver;


# direct methods
.method constructor <init>(Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/os/OutcomeReceiver;)V
    .registers 3

    .line 1287
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkControllerService$6;->val$receiver:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/IOtStatusReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 4

    .line 1295
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$6;->val$receiver:Landroid/os/OutcomeReceiver;

    new-instance v0, Landroid/net/thread/ThreadNetworkException;

    .line 1296
    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkControllerService;->-$$Nest$smotErrorToAndroidError(I)I

    move-result p1

    invoke-direct {v0, p1, p2}, Landroid/net/thread/ThreadNetworkException;-><init>(ILjava/lang/String;)V

    .line 1295
    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onSuccess()V
    .registers 2

    .line 1290
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkControllerService$6;->val$receiver:Landroid/os/OutcomeReceiver;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method
