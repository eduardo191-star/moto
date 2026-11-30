.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;
.super Lvendor/mediatek/hardware/mbrainj/IMBrainJava$Stub;
.source "MBrainLocalService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MBrainJava"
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

    .line 1239
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Lvendor/mediatek/hardware/mbrainj/IMBrainJava$Stub;-><init>()V

    return-void
.end method

.method private sendMessageToMBrain()V
    .registers 4

    .line 1269
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    move-result-object v0

    const-string v1, "this is callback after notify() from MBrain"

    invoke-virtual {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->sendMessageToService(Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    .line 1272
    goto :goto_14

    .line 1270
    :catch_c
    move-exception v0

    .line 1271
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MBrainLocalService"

    const-string v2, "IMBrainJava sendMessageToService RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1273
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_14
    return-void
.end method


# virtual methods
.method public getData(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "request"    # Ljava/lang/String;

    .line 1254
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 1264
    const-string v0, "9e1750e79506cb9be0113cec395852f90000558d"

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 1259
    const/4 v0, 0x1

    return v0
.end method

.method public notify(Ljava/lang/String;)V
    .registers 2
    .param p1, "request"    # Ljava/lang/String;

    .line 1249
    return-void
.end method
