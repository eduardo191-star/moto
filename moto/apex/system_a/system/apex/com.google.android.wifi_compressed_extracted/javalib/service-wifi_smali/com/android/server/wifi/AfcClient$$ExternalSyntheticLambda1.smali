.class public final synthetic Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AfcClient;

.field public final synthetic f$1:Lcom/android/server/wifi/entitlement/http/HttpRequest;

.field public final synthetic f$2:Landroid/os/Handler;

.field public final synthetic f$3:Lcom/android/server/wifi/AfcClient$Callback;

.field public final synthetic f$4:Lcom/android/server/wifi/AfcLocation;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AfcClient;Lcom/android/server/wifi/entitlement/http/HttpRequest;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcLocation;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/AfcClient;

    iput-object p2, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/entitlement/http/HttpRequest;

    iput-object p3, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$2:Landroid/os/Handler;

    iput-object p4, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/wifi/AfcClient$Callback;

    iput-object p5, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/wifi/AfcLocation;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/AfcClient;

    iget-object v1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/entitlement/http/HttpRequest;

    iget-object v2, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$2:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/wifi/AfcClient$Callback;

    iget-object p0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/wifi/AfcLocation;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/AfcClient;->$r8$lambda$Gx5BkDdI4yi9Ei4NxuoCijX8OFE(Lcom/android/server/wifi/AfcClient;Lcom/android/server/wifi/entitlement/http/HttpRequest;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcLocation;)V

    return-void
.end method
