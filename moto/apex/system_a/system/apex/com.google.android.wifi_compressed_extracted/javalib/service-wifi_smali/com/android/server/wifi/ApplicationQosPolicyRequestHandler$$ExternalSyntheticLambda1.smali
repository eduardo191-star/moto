.class public final synthetic Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    iput-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->$r8$lambda$Rj8CT-T9LZva8xv3hN3D81AvbBg(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;Ljava/lang/String;Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$CallbackParams;)V

    return-void
.end method
