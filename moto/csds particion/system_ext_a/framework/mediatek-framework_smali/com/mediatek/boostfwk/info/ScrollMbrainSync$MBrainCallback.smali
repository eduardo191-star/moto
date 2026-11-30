.class Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback;
.super Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;
.source "ScrollMbrainSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/info/ScrollMbrainSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MBrainCallback"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback;->this$0:Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    invoke-direct {p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$MBrainCallback;-><init>(Lcom/mediatek/boostfwk/info/ScrollMbrainSync;)V

    return-void
.end method


# virtual methods
.method public blacklist getDataFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;)Z
    .registers 3
    .param p1, "cbData"    # Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 211
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 216
    const-string v0, "a2f1afa1d6ee2157fe60786fde5f5b45ad3f7267"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 221
    const/4 v0, 0x5

    return v0
.end method

.method public blacklist getMessgeFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)Z
    .registers 3
    .param p1, "inputData"    # Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 206
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist notifyToClient(Ljava/lang/String;)Z
    .registers 7
    .param p1, "callbackData"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 193
    const-string v0, "ScrollMbrainSync"

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 194
    .local v1, "callbackObj":Lorg/json/JSONObject;
    const-string v2, "touchdebug"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 197
    .local v2, "touchDebugInfo":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MBrainCallback notifyToClient , touchDebugInfo = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_24} :catch_26

    .line 200
    nop

    .end local v1    # "callbackObj":Lorg/json/JSONObject;
    .end local v2    # "touchDebugInfo":I
    goto :goto_41

    .line 198
    :catch_26
    move-exception v1

    .line 199
    .local v1, "e":Lorg/json/JSONException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invlaid callback data: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    .end local v1    # "e":Lorg/json/JSONException;
    :goto_41
    const/4 v0, 0x1

    return v0
.end method
