.class public final synthetic Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AfcClient$Callback;

.field public final synthetic f$1:Lorg/json/JSONException;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AfcClient$Callback;Lorg/json/JSONException;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    iput-object p2, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;->f$1:Lorg/json/JSONException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    iget-object p0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;->f$1:Lorg/json/JSONException;

    invoke-static {v0, p0}, Lcom/android/server/wifi/AfcClient;->$r8$lambda$u-xRMsdoEDm7z8KIImsK-BgmiyI(Lcom/android/server/wifi/AfcClient$Callback;Lorg/json/JSONException;)V

    return-void
.end method
