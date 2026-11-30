.class public final synthetic Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AfcClient$Callback;

.field public final synthetic f$1:Lcom/android/server/wifi/AfcServerResponse;

.field public final synthetic f$2:Lcom/android/server/wifi/AfcLocation;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcServerResponse;Lcom/android/server/wifi/AfcLocation;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    iput-object p2, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/wifi/AfcServerResponse;

    iput-object p3, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/AfcLocation;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    iget-object v1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/wifi/AfcServerResponse;

    iget-object p0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/AfcLocation;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/AfcClient;->$r8$lambda$FRu5bxVGRiiCM9_mQN7zL9kbCAc(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcServerResponse;Lcom/android/server/wifi/AfcLocation;)V

    return-void
.end method
