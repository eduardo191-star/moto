.class public final synthetic Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;

    iput-object p2, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;

    iget-object v1, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;->$r8$lambda$VFuMArhZId6X9Bleye5_iuTXW30(Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler$ApCallback;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
