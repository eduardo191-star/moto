.class Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;
.super Landroid/telephony/data/DataService$DataServiceProvider;
.source "IwlanDataService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/IwlanDataService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IwlanDataServiceProvider"
.end annotation


# instance fields
.field private final blacklist mCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/Message;",
            "Landroid/telephony/data/DataServiceCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private final blacklist mLooper:Landroid/os/Looper;

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallbackMap(Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mtoResultCode(Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;Ljava/lang/Throwable;)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->toResultCode(Ljava/lang/Throwable;)I

    move-result p0

    return p0
.end method

.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/IwlanDataService;I)V
    .registers 7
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

    .line 93
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;

    .line 94
    invoke-direct {p0, p1, p2}, Landroid/telephony/data/DataService$DataServiceProvider;-><init>(Landroid/telephony/data/DataService;I)V

    .line 83
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    .line 96
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->getSlotIndex()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 98
    new-instance v0, Landroid/os/HandlerThread;

    const-class v1, Lcom/mediatek/internal/telephony/data/IwlanDataService;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    .line 99
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 100
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mLooper:Landroid/os/Looper;

    .line 101
    new-instance v0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider$1;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1, p1}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider$1;-><init>(Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;Landroid/os/Looper;Lcom/mediatek/internal/telephony/data/IwlanDataService;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    .line 147
    const-string v0, "Register for data call list changed."

    invoke-static {p1, v0}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/android/internal/telephony/CommandsInterface;->registerForDataCallListChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 150
    const-string v0, "Register for apn unthrottled."

    invoke-static {p1, v0}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 151
    iget-object p1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p1, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x7

    invoke-interface {p1, v0, v1, v3}, Lcom/android/internal/telephony/CommandsInterface;->registerForApnUnthrottled(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 152
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/IwlanDataService;ILcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;-><init>(Lcom/mediatek/internal/telephony/data/IwlanDataService;I)V

    return-void
.end method

.method private blacklist toResultCode(Ljava/lang/Throwable;)I
    .registers 6
    .param p1, "t"    # Ljava/lang/Throwable;

    .line 157
    if-nez p1, :cond_4

    .line 158
    const/4 v0, 0x0

    return v0

    .line 160
    :cond_4
    instance-of v0, p1, Lcom/android/internal/telephony/CommandException;

    const/4 v1, 0x4

    if-eqz v0, :cond_17

    .line 161
    move-object v0, p1

    check-cast v0, Lcom/android/internal/telephony/CommandException;

    .line 162
    .local v0, "ce":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v2, v3, :cond_16

    .line 163
    const/4 v1, 0x1

    return v1

    .line 165
    :cond_16
    return v1

    .line 168
    .end local v0    # "ce":Lcom/android/internal/telephony/CommandException;
    :cond_17
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Throwable is of type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " but should be CommandException"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 170
    return v1
.end method


# virtual methods
.method public blacklist cancelHandover(ILandroid/telephony/data/DataServiceCallback;)V
    .registers 6
    .param p1, "cid"    # I
    .param p2, "callback"    # Landroid/telephony/data/DataServiceCallback;

    .line 240
    const/4 v0, 0x0

    .line 243
    .local v0, "message":Landroid/os/Message;
    if-eqz p2, :cond_f

    .line 244
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 245
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :cond_f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, v0, p1}, Lcom/android/internal/telephony/CommandsInterface;->cancelHandover(Landroid/os/Message;I)V

    .line 248
    return-void
.end method

.method public whitelist test-api close()V
    .registers 3

    .line 252
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    invoke-interface {v0, v1}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForDataCallListChanged(Landroid/os/Handler;)V

    .line 253
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 254
    return-void
.end method

.method public whitelist deactivateDataCall(IILandroid/telephony/data/DataServiceCallback;)V
    .registers 7
    .param p1, "cid"    # I
    .param p2, "reason"    # I
    .param p3, "callback"    # Landroid/telephony/data/DataServiceCallback;

    .line 198
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deactivateDataCall "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->getSlotIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 200
    const/4 v0, 0x0

    .line 203
    .local v0, "message":Landroid/os/Message;
    if-eqz p3, :cond_2b

    .line 204
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 205
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v1, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    :cond_2b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, p1, p2, v0}, Lcom/android/internal/telephony/CommandsInterface;->deactivateDataCall(IILandroid/os/Message;)V

    .line 209
    return-void
.end method

.method public whitelist requestDataCallList(Landroid/telephony/data/DataServiceCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/data/DataServiceCallback;

    .line 213
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestDataCallList "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->getSlotIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 215
    const/4 v0, 0x0

    .line 218
    .local v0, "message":Landroid/os/Message;
    if-eqz p1, :cond_2b

    .line 219
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 220
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    :cond_2b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, v0}, Lcom/android/internal/telephony/CommandsInterface;->getDataCallList(Landroid/os/Message;)V

    .line 223
    return-void
.end method

.method public whitelist setupDataCall(ILandroid/telephony/data/DataProfile;ZZILandroid/net/LinkProperties;ILandroid/telephony/data/NetworkSliceInfo;Landroid/telephony/data/TrafficDescriptor;ZLandroid/telephony/data/DataServiceCallback;)V
    .registers 27
    .param p1, "accessNetworkType"    # I
    .param p2, "dataProfile"    # Landroid/telephony/data/DataProfile;
    .param p3, "isRoaming"    # Z
    .param p4, "allowRoaming"    # Z
    .param p5, "reason"    # I
    .param p6, "linkProperties"    # Landroid/net/LinkProperties;
    .param p7, "pduSessionId"    # I
    .param p8, "sliceInfo"    # Landroid/telephony/data/NetworkSliceInfo;
    .param p9, "trafficDescriptor"    # Landroid/telephony/data/TrafficDescriptor;
    .param p10, "matchAllRuleAllowed"    # Z
    .param p11, "callback"    # Landroid/telephony/data/DataServiceCallback;

    .line 181
    move-object v0, p0

    move-object/from16 v1, p11

    iget-object v2, v0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setupDataCall "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->getSlotIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 183
    const/4 v2, 0x0

    .line 186
    .local v2, "message":Landroid/os/Message;
    if-eqz v1, :cond_2e

    .line 187
    iget-object v3, v0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v2

    .line 188
    iget-object v3, v0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    :cond_2e
    iget-object v3, v0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v4, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    move/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v7, p4

    move/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    move/from16 v13, p10

    move-object v14, v2

    invoke-interface/range {v4 .. v14}, Lcom/android/internal/telephony/CommandsInterface;->setupDataCall(ILandroid/telephony/data/DataProfile;ZILandroid/net/LinkProperties;ILandroid/telephony/data/NetworkSliceInfo;Landroid/telephony/data/TrafficDescriptor;ZLandroid/os/Message;)V

    .line 194
    return-void
.end method

.method public blacklist startHandover(ILandroid/telephony/data/DataServiceCallback;)V
    .registers 6
    .param p1, "cid"    # I
    .param p2, "callback"    # Landroid/telephony/data/DataServiceCallback;

    .line 227
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->this$0:Lcom/mediatek/internal/telephony/data/IwlanDataService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startHandover "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->getSlotIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V

    .line 228
    const/4 v0, 0x0

    .line 231
    .local v0, "message":Landroid/os/Message;
    if-eqz p2, :cond_2b

    .line 232
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x5

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 233
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    :cond_2b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, v0, p1}, Lcom/android/internal/telephony/CommandsInterface;->startHandover(Landroid/os/Message;I)V

    .line 236
    return-void
.end method
