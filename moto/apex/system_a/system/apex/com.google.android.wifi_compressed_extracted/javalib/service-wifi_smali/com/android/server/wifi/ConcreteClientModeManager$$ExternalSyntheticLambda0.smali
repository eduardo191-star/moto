.class public final synthetic Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ConcreteClientModeManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final send()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->$r8$lambda$8k-N-XZCmRhKIdTTBTvKek-ArUk(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method
