.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;
.super Landroid/content/BroadcastReceiver;
.source "MBrainLocalService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 867
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private checkShutDownOrReboot(Ljava/lang/String;)I
    .registers 7
    .param p1, "action"    # Ljava/lang/String;

    .line 892
    const/4 v0, -0x1

    .line 893
    .local v0, "turnOffState":I
    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 894
    const/4 v0, 0x0

    goto :goto_14

    .line 895
    :cond_b
    const-string v1, "android.intent.action.REBOOT"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 896
    const/4 v0, 0x1

    .line 900
    :cond_14
    :goto_14
    const-string v1, "sys.shutdown.requested"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 901
    .local v1, "shutdownAction":Ljava/lang/String;
    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2f

    .line 902
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x31

    if-ne v3, v4, :cond_2e

    const/4 v2, 0x1

    :cond_2e
    move v0, v2

    .line 904
    :cond_2f
    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 870
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 871
    .local v0, "action":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;->checkShutDownOrReboot(Ljava/lang/String;)I

    move-result v1

    .line 872
    .local v1, "state":I
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$misMBrainServiceWrapperInitialized(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v2

    const-string v3, "MBrainLocalService"

    if-eqz v2, :cond_3e

    .line 874
    :try_start_12
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 875
    .local v2, "test":Lorg/json/JSONObject;
    const-string v4, "state"

    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 876
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 877
    .local v4, "notifyInfo":Ljava/lang/String;
    invoke-static {v4}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3d

    .line 879
    iget-object v5, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v5}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyDeviceShutDownToService(Ljava/lang/String;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_2f} :catch_37
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_2f} :catch_30

    goto :goto_3d

    .line 883
    .end local v2    # "test":Lorg/json/JSONObject;
    .end local v4    # "notifyInfo":Ljava/lang/String;
    :catch_30
    move-exception v2

    .line 884
    .local v2, "ex":Lorg/json/JSONException;
    const-string v4, "notifyDeviceShutDownToService JSONException"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v2    # "ex":Lorg/json/JSONException;
    goto :goto_3d

    .line 881
    :catch_37
    move-exception v2

    .line 882
    .local v2, "e":Landroid/os/RemoteException;
    const-string v4, "notifyDeviceShutDownToService RemoteException"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_3d
    :goto_3d
    goto :goto_43

    .line 887
    :cond_3e
    const-string v2, "notifyDeviceShutDownToService failed"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    :goto_43
    return-void
.end method
