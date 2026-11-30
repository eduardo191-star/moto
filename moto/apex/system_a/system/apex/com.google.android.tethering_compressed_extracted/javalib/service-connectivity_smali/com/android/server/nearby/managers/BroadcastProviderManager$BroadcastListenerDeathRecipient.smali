.class public Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;
.super Ljava/lang/Object;
.source "BroadcastProviderManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/managers/BroadcastProviderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BroadcastListenerDeathRecipient"
.end annotation


# instance fields
.field public mListener:Landroid/nearby/IBroadcastListener;

.field final synthetic this$0:Lcom/android/server/nearby/managers/BroadcastProviderManager;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/managers/BroadcastProviderManager;Landroid/nearby/IBroadcastListener;)V
    .registers 3

    .line 183
    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;->this$0:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput-object p2, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;->mListener:Landroid/nearby/IBroadcastListener;

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 189
    const-string v0, "BroadcastProvider"

    const-string v1, "Binder is dead - stop broadcast listener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;->this$0:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    iget-object p0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$BroadcastListenerDeathRecipient;->mListener:Landroid/nearby/IBroadcastListener;

    invoke-virtual {v0, p0}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->stopBroadcast(Landroid/nearby/IBroadcastListener;)V

    return-void
.end method
