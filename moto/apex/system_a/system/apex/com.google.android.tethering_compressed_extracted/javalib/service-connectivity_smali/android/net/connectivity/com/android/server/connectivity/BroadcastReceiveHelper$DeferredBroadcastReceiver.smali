.class Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BroadcastReceiveHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeferredBroadcastReceiver"
.end annotation


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mIntentConsumer:Ljava/util/function/Consumer;


# direct methods
.method public static synthetic $r8$lambda$K1DCt7hihZF3ghrbQUzbDRMVbk4(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Handler;Ljava/util/function/Consumer;)V
    .registers 3

    .line 204
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 205
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->mHandler:Landroid/os/Handler;

    .line 206
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->mIntentConsumer:Ljava/util/function/Consumer;

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 2

    .line 212
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->mIntentConsumer:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 211
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 212
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;->mHandler:Landroid/os/Handler;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$DeferredBroadcastReceiver;Landroid/content/Intent;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
