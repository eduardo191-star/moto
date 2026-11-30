.class Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;
.super Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;
.source "MbrainDebugManagerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/view/impl/MbrainDebugManagerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MBrainCallback"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;->this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;

    invoke-direct {p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;-><init>(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;)V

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

    .line 259
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 263
    const-string v0, "a2f1afa1d6ee2157fe60786fde5f5b45ad3f7267"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 267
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

    .line 255
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist notifyToClient(Ljava/lang/String;)Z
    .registers 8
    .param p1, "callbackData"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 243
    const-string v0, "MbrainDebugManagerImpl"

    const/4 v1, 0x1

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 244
    .local v2, "callbackObj":Lorg/json/JSONObject;
    const-string v3, "touchdebug"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 245
    .local v3, "touchDebugInfo":I
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;->this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;

    if-ne v3, v1, :cond_15

    move v5, v1

    goto :goto_16

    :cond_15
    const/4 v5, 0x0

    :goto_16
    invoke-static {v4, v5}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->-$$Nest$fputmIsTouchDebugEnabled(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;Z)V

    .line 246
    iget-object v4, p0, Lcom/mediatek/view/impl/MbrainDebugManagerImpl$MBrainCallback;->this$0:Lcom/mediatek/view/impl/MbrainDebugManagerImpl;

    invoke-static {v4}, Lcom/mediatek/view/impl/MbrainDebugManagerImpl;->-$$Nest$fgetmIsTouchDebugEnabled(Lcom/mediatek/view/impl/MbrainDebugManagerImpl;)Z

    move-result v4

    sput-boolean v4, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    .line 247
    const-string v4, "MBrainCallback notifyToClient"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_26} :catch_28

    .line 250
    nop

    .end local v2    # "callbackObj":Lorg/json/JSONObject;
    .end local v3    # "touchDebugInfo":I
    goto :goto_43

    .line 248
    :catch_28
    move-exception v2

    .line 249
    .local v2, "e":Lorg/json/JSONException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invlaid callback data: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    .end local v2    # "e":Lorg/json/JSONException;
    :goto_43
    return v1
.end method
