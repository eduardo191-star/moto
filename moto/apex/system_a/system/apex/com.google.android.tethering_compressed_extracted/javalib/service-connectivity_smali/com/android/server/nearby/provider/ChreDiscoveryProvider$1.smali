.class Lcom/android/server/nearby/provider/ChreDiscoveryProvider$1;
.super Landroid/content/BroadcastReceiver;
.source "ChreDiscoveryProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/ChreDiscoveryProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;)V
    .registers 2

    .line 88
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 91
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    .line 92
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.USER_PRESENT"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    .line 91
    :goto_1c
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 93
    const-string p2, "[ChreDiscoveryProvider] update nanoapp screen status: %B"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "NearbyService"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreDiscoveryProvider$1;->this$0:Lcom/android/server/nearby/provider/ChreDiscoveryProvider;

    invoke-static {p0, p1}, Lcom/android/server/nearby/provider/ChreDiscoveryProvider;->-$$Nest$msendScreenUpdate(Lcom/android/server/nearby/provider/ChreDiscoveryProvider;Ljava/lang/Boolean;)V

    return-void
.end method
