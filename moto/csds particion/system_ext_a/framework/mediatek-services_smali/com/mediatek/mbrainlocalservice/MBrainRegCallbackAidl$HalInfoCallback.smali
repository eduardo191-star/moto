.class Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;
.super Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;
.source "MBrainRegCallbackAidl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HalInfoCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;


# direct methods
.method private constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    invoke-direct {p0}, Lvendor/mediatek/hardware/mbrain/IMBrainCallbacks$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;)V

    return-void
.end method


# virtual methods
.method public getDataFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;)Z
    .registers 3
    .param p1, "cbData"    # Lvendor/mediatek/hardware/mbrain/MBrain_CallbackDataType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 117
    const/4 v0, 0x1

    return v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 121
    const-string v0, "a2f1afa1d6ee2157fe60786fde5f5b45ad3f7267"

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 125
    const/4 v0, 0x5

    return v0
.end method

.method public getMessgeFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)Z
    .registers 3
    .param p1, "inputData"    # Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->-$$Nest$fgetmServiceInfoCallback(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;)Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;->getMessgeFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)Z

    move-result v0

    return v0
.end method

.method public notifyToClient(Ljava/lang/String;)Z
    .registers 3
    .param p1, "callbackData"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl$HalInfoCallback;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;->-$$Nest$fgetmServiceInfoCallback(Lcom/mediatek/mbrainlocalservice/MBrainRegCallbackAidl;)Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;->notifyToClient(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
