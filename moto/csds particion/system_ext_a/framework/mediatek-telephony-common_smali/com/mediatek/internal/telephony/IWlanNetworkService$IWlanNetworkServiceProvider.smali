.class Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;
.super Landroid/telephony/NetworkService$NetworkServiceProvider;
.source "IWlanNetworkService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/IWlanNetworkService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IWlanNetworkServiceProvider"
.end annotation


# static fields
.field public static final blacklist GET_IWLAN_REGISTRATION_STATE_DONE:I = 0x2

.field public static final blacklist IWLAN_REGISTRATION_STATE_CHANGED:I = 0x1


# instance fields
.field private final blacklist mCallbackMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/Message;",
            "Landroid/telephony/NetworkServiceCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mLooper:Landroid/os/Looper;

.field private blacklist mWfcState:I

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallbackMap(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mCallbackMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWfcState(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mWfcState:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWfcState(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mWfcState:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcreateRegistrationState(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;I)Landroid/telephony/NetworkRegistrationInfo;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->createRegistrationState(I)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p0

    return-object p0
.end method

.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/IWlanNetworkService;I)V
    .registers 5
    .param p2, "slotId"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    .line 116
    invoke-direct {p0, p1, p2}, Landroid/telephony/NetworkService$NetworkServiceProvider;-><init>(Landroid/telephony/NetworkService;I)V

    .line 99
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mCallbackMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 108
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mWfcState:I

    .line 110
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mLock:Ljava/lang/Object;

    .line 118
    const-string v0, "IWlanNetworkServiceProvider construct."

    invoke-static {p1, v0}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 119
    new-instance v0, Landroid/os/HandlerThread;

    const-class v1, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    .line 120
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 121
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mLooper:Landroid/os/Looper;

    .line 122
    new-instance v0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1, p1}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider$1;-><init>(Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;Landroid/os/Looper;Lcom/mediatek/internal/telephony/IWlanNetworkService;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandler:Landroid/os/Handler;

    .line 161
    return-void
.end method

.method private blacklist createRegistrationState(I)Landroid/telephony/NetworkRegistrationInfo;
    .registers 30
    .param p1, "state"    # I

    .line 197
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const-string v3, "createRegistrationState."

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 198
    const/4 v2, 0x2

    .line 199
    .local v2, "domain":I
    const/4 v3, 0x2

    .line 201
    .local v3, "transportType":I
    const/4 v4, 0x0

    .line 202
    .local v4, "regState":I
    const/4 v5, 0x0

    .line 203
    .local v5, "accessNetworkTechnology":I
    const/4 v6, 0x1

    if-ne v1, v6, :cond_19

    .line 204
    const/4 v4, 0x1

    .line 205
    const/16 v5, 0x12

    move v15, v4

    move/from16 v19, v5

    goto :goto_28

    .line 206
    :cond_19
    const/4 v7, 0x2

    if-ne v1, v7, :cond_23

    .line 207
    const/4 v4, 0x2

    .line 208
    const/16 v5, 0x12

    move v15, v4

    move/from16 v19, v5

    goto :goto_28

    .line 211
    :cond_23
    const/4 v4, 0x0

    .line 212
    const/4 v5, 0x0

    move v15, v4

    move/from16 v19, v5

    .line 215
    .end local v4    # "regState":I
    .end local v5    # "accessNetworkTechnology":I
    .local v15, "regState":I
    .local v19, "accessNetworkTechnology":I
    :goto_28
    const/16 v20, 0x0

    .line 216
    .local v20, "reasonForDenial":I
    const/4 v14, 0x0

    .line 217
    .local v14, "emergencyOnly":Z
    const/16 v21, 0x0

    .line 218
    .local v21, "maxDataCalls":I
    iget-object v4, v0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    invoke-static {v4, v15, v2, v14}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mgetAvailableServices(Lcom/mediatek/internal/telephony/IWlanNetworkService;IIZ)Ljava/util/ArrayList;

    move-result-object v22

    .line 220
    .local v22, "availableServices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/16 v23, 0x0

    .line 221
    .local v23, "cellIdentity":Landroid/telephony/CellIdentity;
    new-instance v4, Landroid/telephony/LteVopsSupportInfo;

    invoke-direct {v4, v6, v6}, Landroid/telephony/LteVopsSupportInfo;-><init>(II)V

    move-object/from16 v18, v4

    .line 225
    .local v18, "lteVopsSupportInfo":Landroid/telephony/LteVopsSupportInfo;
    new-instance v24, Landroid/telephony/NetworkRegistrationInfo;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/16 v25, 0x0

    move-object/from16 v4, v24

    move v5, v2

    move v6, v3

    move v7, v15

    move/from16 v8, v19

    move/from16 v9, v20

    move v10, v14

    move-object/from16 v11, v22

    move-object/from16 v12, v23

    move/from16 v26, v14

    .end local v14    # "emergencyOnly":Z
    .local v26, "emergencyOnly":Z
    move/from16 v14, v21

    move/from16 v27, v15

    .end local v15    # "regState":I
    .local v27, "regState":I
    move/from16 v15, v25

    invoke-direct/range {v4 .. v18}, Landroid/telephony/NetworkRegistrationInfo;-><init>(IIIIIZLjava/util/List;Landroid/telephony/CellIdentity;Ljava/lang/String;IZZZLandroid/telephony/VopsSupportInfo;)V

    return-object v24
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3

    .line 191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    const-string v1, "close."

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mCallbackMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 193
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 194
    return-void
.end method

.method public blacklist getHandler()Landroid/os/Handler;
    .registers 2

    .line 164
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public blacklist getWfcState()I
    .registers 2

    .line 168
    iget v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mWfcState:I

    return v0
.end method

.method public whitelist requestNetworkRegistrationInfo(ILandroid/telephony/NetworkServiceCallback;)V
    .registers 9
    .param p1, "domain"    # I
    .param p2, "callback"    # Landroid/telephony/NetworkServiceCallback;

    .line 173
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNetworkRegistrationState for domain "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", slotid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 174
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getSlotIndex()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 173
    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 175
    const/4 v0, 0x0

    .line 177
    .local v0, "message":Landroid/os/Message;
    const/4 v1, 0x2

    if-ne p1, v1, :cond_39

    .line 178
    iget-object v2, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v2, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 179
    iget-object v1, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->mCallbackMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_61

    .line 182
    :cond_39
    iget-object v3, p0, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->this$0:Lcom/mediatek/internal/telephony/IWlanNetworkService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getNetworkRegistrationState invalid domain "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 183
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/IWlanNetworkService$IWlanNetworkServiceProvider;->getSlotIndex()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 182
    invoke-static {v3, v2}, Lcom/mediatek/internal/telephony/IWlanNetworkService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/IWlanNetworkService;Ljava/lang/String;)V

    .line 184
    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/telephony/NetworkServiceCallback;->onRequestNetworkRegistrationInfoComplete(ILandroid/telephony/NetworkRegistrationInfo;)V

    .line 187
    :goto_61
    return-void
.end method
