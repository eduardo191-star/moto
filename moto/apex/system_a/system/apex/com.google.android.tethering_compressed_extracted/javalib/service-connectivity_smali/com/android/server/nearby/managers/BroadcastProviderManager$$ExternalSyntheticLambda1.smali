.class public final synthetic Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/nearby/managers/BroadcastProviderManager;

.field public final synthetic f$1:Landroid/nearby/IBroadcastListener;

.field public final synthetic f$2:Landroid/nearby/BroadcastRequest;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/nearby/managers/BroadcastProviderManager;Landroid/nearby/IBroadcastListener;Landroid/nearby/BroadcastRequest;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    iput-object p2, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;->f$1:Landroid/nearby/IBroadcastListener;

    iput-object p3, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;->f$2:Landroid/nearby/BroadcastRequest;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    iget-object v1, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;->f$1:Landroid/nearby/IBroadcastListener;

    iget-object p0, p0, Lcom/android/server/nearby/managers/BroadcastProviderManager$$ExternalSyntheticLambda1;->f$2:Landroid/nearby/BroadcastRequest;

    invoke-static {v0, v1, p0}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->$r8$lambda$FZKfQOnI-8OLS5Y9ECHP-CK7m1I(Lcom/android/server/nearby/managers/BroadcastProviderManager;Landroid/nearby/IBroadcastListener;Landroid/nearby/BroadcastRequest;)V

    return-void
.end method
