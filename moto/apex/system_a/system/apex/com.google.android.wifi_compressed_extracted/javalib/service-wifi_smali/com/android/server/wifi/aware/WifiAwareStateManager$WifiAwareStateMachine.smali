.class Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "WifiAwareStateManager.java"


# instance fields
.field private final mBootstrappingConfirmTimeoutMessages:Landroid/util/SparseArray;

.field private mCurrentCommand:Landroid/os/Message;

.field private mCurrentTransactionId:S

.field private final mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

.field private final mDefaultState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;

.field private final mFwQueuedSendMessages:Ljava/util/Map;

.field private final mHostQueuedSendMessages:Landroid/util/SparseArray;

.field public mNextSessionId:I

.field private mNextTransactionId:S

.field private final mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

.field private mSendArrivalSequenceCounter:I

.field private final mSendMessageTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

.field private mSendQueueBlocked:Z

.field private final mWaitForResponseState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitForResponseState;

.field private final mWaitState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;

.field private final mWaitingState:Lcom/android/server/wifi/util/WaitingState;

.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBootstrappingConfirmTimeoutMessages(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mBootstrappingConfirmTimeoutMessages:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentCommand(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/os/Message;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentTransactionId(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)S
    .registers 1

    .line 0
    iget-short p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataPathConfirmTimeoutMessages(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPairingConfirmTimeoutMessages(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitForResponseState(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitForResponseState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitForResponseState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitForResponseState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitState(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentCommand(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;Landroid/os/Message;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentTransactionId(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;S)V
    .registers 2

    .line 0
    iput-short p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessCommand(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;Landroid/os/Message;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->processCommand(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mprocessNotification(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->processNotification(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessResponse(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->processResponse(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessSendMessageTimeout(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->processSendMessageTimeout()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessTimeout(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->processTimeout(Landroid/os/Message;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/lang/String;Landroid/os/Looper;)V
    .registers 8

    .line 2338
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 2339
    invoke-direct {p0, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 2312
    new-instance p2, Lcom/android/server/wifi/util/WaitingState;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/util/WaitingState;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitingState:Lcom/android/server/wifi/util/WaitingState;

    const/4 p3, 0x1

    .line 2314
    iput-short p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextTransactionId:S

    .line 2315
    iput p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextSessionId:I

    const/4 p3, 0x0

    .line 2318
    iput-short p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    .line 2322
    iput p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    .line 2323
    iput-boolean p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 2324
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    .line 2325
    new-instance p3, Ljava/util/LinkedHashMap;

    invoke-direct {p3}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    .line 2326
    new-instance p3, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object v0

    .line 2327
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const-string v2, "WifiAwareStateManager HAL Send Message Timeout"

    const/4 v3, 0x5

    invoke-direct {p3, v0, v1, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendMessageTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    .line 2331
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    .line 2333
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    .line 2335
    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mBootstrappingConfirmTimeoutMessages:Landroid/util/SparseArray;

    .line 2340
    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f050021

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 2342
    new-instance p3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;

    invoke-direct {p3, p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;I)V

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDefaultState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;

    .line 2343
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;I)V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;

    .line 2344
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitForResponseState;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitForResponseState;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;I)V

    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitForResponseState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitForResponseState;

    .line 2345
    invoke-virtual {p0, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2346
    invoke-virtual {p0, v0, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2347
    invoke-virtual {p0, p2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2348
    invoke-virtual {p0, v1, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2350
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    const/16 p1, 0x100

    .line 2351
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    return-void
.end method

.method private isUidExceededMessageQueueDepthLimit(I)Z
    .registers 9

    .line 3844
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x32

    if-ge v0, v2, :cond_c

    return v1

    :cond_c
    move v3, v1

    move v4, v3

    :goto_e
    if-ge v3, v0, :cond_2d

    .line 3850
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    invoke-virtual {v5}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "uid"

    .line 3851
    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    if-ne v5, p1, :cond_2a

    add-int/lit8 v4, v4, 0x1

    if-lt v4, v2, :cond_2a

    const/4 p0, 0x1

    return p0

    :cond_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_2d
    return v1
.end method

.method private processCommand(Landroid/os/Message;)Z
    .registers 40

    move-object/from16 v3, p0

    move-object/from16 v2, p1

    .line 2980
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    const-string v9, "WifiAwareStateManager"

    if-eqz v0, :cond_1f

    .line 2981
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processCommand: msg="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2984
    :cond_1f
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    .line 2985
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "processCommand: receiving a command (msg="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ") but current (previous) command isn\'t null (prev_msg="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2989
    iput-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 2992
    :cond_46
    iget-short v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextTransactionId:S

    add-int/lit8 v4, v0, 0x1

    int-to-short v4, v4

    iput-short v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextTransactionId:S

    iput-short v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    .line 2996
    iget v4, v2, Landroid/os/Message;->arg1:I

    const-string v5, "uid"

    const-string v6, "data_path_request"

    const-string v7, "mac_address"

    const-string v8, "out_of_band"

    const-string v10, "app_info"

    const-string v11, "interface_name"

    const-string v12, "ndp_id"

    const-string v13, "pairing_pmk"

    const-string v14, "pairing_cipher_suite"

    const-string v15, "pairing_akm"

    const-string v1, "pairing_type"

    move/from16 v17, v4

    const-string v4, "pairing_password"

    move-object/from16 v18, v5

    const-string v5, "bootstrapping_method"

    move-object/from16 v19, v6

    const-string v6, "message_id"

    move-object/from16 v20, v7

    const-string v7, "config"

    move-object/from16 v21, v7

    const-string v7, "peer_id"

    move-object/from16 v22, v8

    const-string v8, "session_id"

    move-object/from16 v24, v10

    const/4 v10, 0x0

    packed-switch v17, :pswitch_data_64a

    .line 3401
    :pswitch_85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processCommand: this isn\'t a COMMAND -- msg="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_96
    :goto_96
    move v8, v10

    goto/16 :goto_638

    .line 3395
    :pswitch_99
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->createAllDataPathInterfaces()V

    goto :goto_96

    .line 3352
    :pswitch_9f
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3353
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v1, :cond_b3

    .line 3355
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 3356
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 3358
    :cond_b3
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v1, v4, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mendPairingLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SI)Z

    move-result v8

    goto/16 :goto_638

    .line 3387
    :pswitch_bd
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3388
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 3390
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v4, v5, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mresumeSessionLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SII)Z

    move-result v8

    goto/16 :goto_638

    .line 3379
    :pswitch_d1
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3380
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 3382
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v4, v5, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$msuspendSessionLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SII)Z

    move-result v8

    goto/16 :goto_638

    .line 3203
    :pswitch_e5
    iget v13, v2, Landroid/os/Message;->arg2:I

    .line 3204
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 3205
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 3206
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 3207
    const-string v1, "bootstrapping_accept"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v17

    .line 3208
    const-string v1, "bootstrapping_request_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v16

    .line 3209
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 3210
    iget-object v11, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static/range {v11 .. v18}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mrespondToBootstrappingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIIIZI)Z

    move-result v8

    goto/16 :goto_638

    .line 3188
    :pswitch_10d
    iget v13, v2, Landroid/os/Message;->arg2:I

    .line 3189
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 3190
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 3191
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 3192
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v16

    .line 3193
    const-string v1, "bootstrapping_come_back_cookie"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v17

    .line 3195
    const-string v1, "bootstrapping_is_come_back"

    .line 3196
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v18

    .line 3197
    const-string v1, "ssi_data"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v19

    .line 3198
    iget-object v11, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static/range {v11 .. v19}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$minitiateBootstrappingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIII[BZ[B)Z

    move-result v8

    goto/16 :goto_638

    .line 3171
    :pswitch_13b
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3172
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    .line 3173
    invoke-virtual {v5, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 3174
    invoke-virtual {v5, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 3175
    const-string v8, "pairing_request_id"

    invoke-virtual {v5, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v16

    .line 3176
    invoke-virtual {v5, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 3177
    invoke-virtual {v5, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 3178
    invoke-virtual {v5, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 3179
    invoke-virtual {v5, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v22

    .line 3180
    invoke-virtual {v5, v13}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v19

    .line 3181
    const-string v1, "pairing_accept"

    invoke-virtual {v5, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v17

    .line 3182
    iget-object v11, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    move v13, v0

    move v14, v6

    move v15, v7

    invoke-static/range {v11 .. v22}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mrespondToPairingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIIIZI[BLjava/lang/String;II)Z

    move-result v8

    goto/16 :goto_638

    .line 3156
    :pswitch_176
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3157
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    .line 3158
    invoke-virtual {v5, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 3159
    invoke-virtual {v5, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 3160
    invoke-virtual {v5, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 3161
    invoke-virtual {v5, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 3162
    invoke-virtual {v5, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 3163
    invoke-virtual {v5, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 3164
    invoke-virtual {v5, v13}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v19

    .line 3165
    iget-object v11, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    move v13, v0

    move v14, v6

    move v15, v7

    invoke-static/range {v11 .. v20}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$minitiateNanPairingRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIILjava/lang/String;II[BI)Z

    move-result v8

    goto/16 :goto_638

    .line 3065
    :pswitch_1a5
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v10}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fputmAwareIsDisabling(Lcom/android/server/wifi/aware/WifiAwareStateManager;Z)V

    .line 3067
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeApi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move-result-object v0

    iget-short v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->disable(S)Z

    move-result v0

    if-nez v0, :cond_1c1

    .line 3068
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    const/16 v4, 0x9

    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onDisableResponse(SI)V

    :cond_1c1
    const/4 v8, 0x1

    goto/16 :goto_638

    .line 3375
    :pswitch_1c4
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeManager(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->releaseAware()V

    goto/16 :goto_96

    .line 3370
    :pswitch_1cf
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/WorkSource;

    .line 3371
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeManager(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->tryToGetAware(Landroid/os/WorkSource;)V

    goto/16 :goto_96

    .line 3362
    :pswitch_1de
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_200

    .line 3363
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiManager(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/net/wifi/WifiManager;

    move-result-object v0

    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/os/Handler;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;

    iget-object v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/WifiAwareStateManager-IA;)V

    invoke-virtual {v0, v1, v4}, Landroid/net/wifi/WifiManager;->registerActiveCountryCodeChangedCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V

    .line 3366
    :cond_200
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeManager(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    move-result-object v0

    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->start(Landroid/os/Handler;)V

    goto/16 :goto_96

    .line 3073
    :pswitch_20f
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mreconfigureLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;S)Z

    move-result v8

    goto/16 :goto_638

    .line 3215
    :pswitch_217
    iget-boolean v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    if-nez v0, :cond_281

    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_224

    goto :goto_281

    .line 3222
    :cond_224
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_243

    .line 3223
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processCommand: SEND_TOP_OF_QUEUE_MESSAGE - sendArrivalSequenceCounter="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    .line 3225
    invoke-virtual {v1, v10}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3223
    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3227
    :cond_243
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v0, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 3228
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v1, v10}, Landroid/util/SparseArray;->removeAt(I)V

    .line 3230
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 3231
    iget v13, v0, Landroid/os/Message;->arg2:I

    .line 3232
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 3233
    const-string v4, "message_peer_id"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 3234
    const-string v4, "message"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v16

    .line 3235
    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 3237
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "send_message"

    invoke-virtual {v1, v4, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 3239
    iget-object v11, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static/range {v11 .. v17}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$msendFollowonMessageLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIII[BI)Z

    move-result v8

    goto/16 :goto_638

    .line 3216
    :cond_281
    :goto_281
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_96

    .line 3217
    const-string v0, "processCommand: SEND_TOP_OF_QUEUE_MESSAGE - blocked or empty host queue"

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_96

    .line 3323
    :pswitch_290
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 3325
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "is_legacy_api"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2e5

    .line 3327
    iget v1, v2, Landroid/os/Message;->arg2:I

    .line 3328
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3329
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 3330
    iget-object v6, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmClients(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-eqz v1, :cond_2e3

    .line 3332
    invoke-virtual {v1, v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object v1

    if-eqz v1, :cond_2e3

    .line 3334
    invoke-virtual {v1, v5}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getNdpId(I)I

    move-result v0

    .line 3335
    iget-short v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-virtual {v1, v4, v0, v5}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->endDataPath(SII)Z

    move-result v8

    .line 3337
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->delete(I)V

    .line 3338
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mcleanupNdi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    goto :goto_2ee

    :cond_2e3
    const/4 v8, 0x1

    goto :goto_2ee

    .line 3342
    :cond_2e5
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v1, v4, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mendDataPathLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SI)Z

    move-result v1

    move v8, v1

    .line 3344
    :goto_2ee
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v1, :cond_638

    .line 3346
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 3347
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    goto/16 :goto_638

    :pswitch_302
    const/4 v6, 0x0

    .line 3301
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 3303
    invoke-virtual {v0, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v28

    .line 3304
    iget-object v1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v1, :cond_312

    move-object/from16 v32, v6

    goto :goto_316

    .line 3305
    :cond_312
    check-cast v1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    move-object/from16 v32, v1

    .line 3306
    :goto_316
    const-string v1, "accept_state"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v27

    .line 3307
    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v1, v24

    .line 3308
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v30

    move-object/from16 v4, v22

    .line 3309
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v31

    move-object/from16 v5, v20

    .line 3310
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v33

    .line 3311
    iget v1, v2, Landroid/os/Message;->arg2:I

    .line 3312
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v36

    .line 3313
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v34

    move-object/from16 v9, v19

    .line 3315
    invoke-virtual {v0, v9}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object/from16 v37, v0

    check-cast v37, Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 3316
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    move-object/from16 v25, v0

    move/from16 v35, v1

    move/from16 v26, v4

    invoke-static/range {v25 .. v37}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mrespondToDataPathRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SZILjava/lang/String;[BZLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;[BIIILandroid/net/wifi/aware/AwareDataPathRequest;)Z

    move-result v8

    goto/16 :goto_638

    :pswitch_356
    move-object/from16 v9, v19

    move-object/from16 v5, v20

    move-object/from16 v4, v22

    move-object/from16 v1, v24

    const/4 v6, 0x0

    .line 3277
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 3279
    iget-object v12, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez v12, :cond_369

    :goto_367
    move-object v14, v6

    goto :goto_36d

    .line 3280
    :cond_369
    move-object v6, v12

    check-cast v6, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    goto :goto_367

    .line 3282
    :goto_36d
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 3283
    iget v6, v2, Landroid/os/Message;->arg2:I

    .line 3284
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v23

    .line 3286
    const-string v7, "channel_request_type"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v16

    .line 3287
    const-string v7, "channel"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 3288
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v18

    .line 3289
    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 3290
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v20

    .line 3291
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v21

    .line 3293
    invoke-virtual {v0, v9}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 3295
    iget-object v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v13, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    move/from16 v22, v6

    invoke-static/range {v12 .. v24}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$minitiateDataPathSetupLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SLandroid/net/wifi/aware/WifiAwareNetworkSpecifier;III[BLjava/lang/String;Z[BIILandroid/net/wifi/aware/AwareDataPathRequest;)Z

    move-result v8

    goto/16 :goto_638

    .line 3273
    :pswitch_3a7
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeApi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move-result-object v0

    iget-short v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    iget-object v4, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->deleteAwareNetworkInterface(SLjava/lang/String;)Z

    move-result v8

    goto/16 :goto_638

    .line 3269
    :pswitch_3b9
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeApi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move-result-object v0

    iget-short v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    iget-object v4, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->createAwareNetworkInterface(SLjava/lang/String;)Z

    move-result v8

    goto/16 :goto_638

    .line 3265
    :pswitch_3cb
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->deleteAllInterfaces()V

    goto/16 :goto_96

    .line 3253
    :pswitch_3d4
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    .line 3257
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-nez v0, :cond_3ea

    .line 3254
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiAwareNativeApi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move-result-object v0

    iget-short v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->getCapabilities(S)Z

    move-result v8

    goto/16 :goto_638

    .line 3257
    :cond_3ea
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_96

    .line 3258
    const-string v0, "COMMAND_TYPE_GET_CAPABILITIES: already have capabilities - skipping"

    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_96

    .line 3249
    :pswitch_3f7
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget v4, v2, Landroid/os/Message;->arg2:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_400

    const/4 v8, 0x1

    goto :goto_401

    :cond_400
    move v8, v10

    :goto_401
    invoke-static {v1, v0, v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mdisableUsageLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SZ)V

    goto/16 :goto_96

    .line 3245
    :pswitch_406
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$menableUsageLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    goto/16 :goto_96

    .line 3125
    :pswitch_40d
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_438

    .line 3126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processCommand: ENQUEUE_SEND_MESSAGE - messageId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3127
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSendArrivalSequenceCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3126
    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3130
    :cond_438
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 3131
    invoke-direct {v3, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->isUidExceededMessageQueueDepthLimit(I)Z

    move-result v1

    if-eqz v1, :cond_479

    .line 3132
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v1

    if-eqz v1, :cond_471

    .line 3133
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "message queue limit exceeded for uid="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " at messageId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3135
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3133
    invoke-static {v9, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3137
    :cond_471
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v5, 0x1

    invoke-static {v0, v2, v5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageSendFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto/16 :goto_96

    .line 3141
    :cond_479
    iget v0, v2, Landroid/os/Message;->what:I

    invoke-virtual {v3, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 3142
    invoke-virtual {v0, v2}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    .line 3143
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "message_arrival_seq"

    iget v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3145
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    iget v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    invoke-virtual {v1, v4, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3146
    iget v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    const/16 v23, 0x1

    add-int/lit8 v0, v0, 0x1

    iput v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    .line 3149
    iget-boolean v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    if-nez v0, :cond_96

    .line 3150
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    goto/16 :goto_96

    .line 3115
    :pswitch_4a7
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3116
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 3117
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    move-object/from16 v5, v21

    .line 3118
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/SubscribeConfig;

    .line 3120
    iget-object v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v6, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v5, v6, v0, v1, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mupdateSubscribeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIILandroid/net/wifi/aware/SubscribeConfig;)Z

    move-result v8

    goto/16 :goto_638

    :pswitch_4c7
    move-object/from16 v5, v21

    .line 3104
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3105
    iget-object v1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 3107
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    .line 3108
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/SubscribeConfig;

    .line 3110
    iget-object v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v6, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v5, v6, v0, v4, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$msubscribeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z

    move-result v8

    goto/16 :goto_638

    :pswitch_4e3
    move-object/from16 v5, v21

    .line 3095
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3096
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 3097
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    .line 3098
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/PublishConfig;

    .line 3099
    iget-object v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v6, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v5, v6, v0, v1, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mupdatePublishLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIILandroid/net/wifi/aware/PublishConfig;)Z

    move-result v8

    goto/16 :goto_638

    :pswitch_503
    move-object/from16 v5, v21

    .line 3084
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3085
    iget-object v1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 3087
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    .line 3088
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/aware/PublishConfig;

    .line 3090
    iget-object v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-short v6, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v5, v6, v0, v4, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mpublishLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)Z

    move-result v8

    goto/16 :goto_638

    .line 3076
    :pswitch_51f
    iget v0, v2, Landroid/os/Message;->arg2:I

    .line 3077
    iget-object v1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 3079
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v4, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mterminateSessionLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II)V

    goto/16 :goto_96

    .line 3059
    :pswitch_530
    iget v1, v2, Landroid/os/Message;->arg2:I

    .line 3061
    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v4, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mdisconnectLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SI)Z

    move-result v8

    goto/16 :goto_638

    :pswitch_53a
    move-object/from16 v1, v18

    move-object/from16 v5, v21

    const/16 v23, 0x1

    .line 2998
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmAwareIsDisabling(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_55c

    .line 2999
    invoke-virtual/range {p0 .. p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 3001
    invoke-static {v2}, Lcom/android/server/wifi/util/WaitingState;->wasMessageInWaitingState(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_96

    .line 3002
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmInterfaceConflictMgr(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/InterfaceConflictManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/InterfaceConflictManager;->reset()V

    goto/16 :goto_96

    .line 3007
    :cond_55c
    iget v13, v2, Landroid/os/Message;->arg2:I

    .line 3008
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v11, v0

    check-cast v11, Landroid/util/Pair;

    .line 3010
    iget-object v0, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v12, v0

    check-cast v12, Landroid/net/wifi/aware/IWifiAwareEventCallback;

    .line 3011
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 3012
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Landroid/net/wifi/aware/ConfigRequest;

    .line 3013
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 3014
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "pid"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 3015
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "calling_package"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3017
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "calling_feature_id"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 3019
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "notify_identity_chg"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v20

    .line 3021
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "aware_offload"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v22

    .line 3023
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "aware_re_enable_from_offload"

    .line 3024
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v16

    .line 3025
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "caller_type"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v24

    .line 3026
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmInterfaceConflictMgr(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/InterfaceConflictManager;

    move-result-object v1

    iget-object v4, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitingState:Lcom/android/server/wifi/util/WaitingState;

    iget-object v5, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mWaitState:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$WaitState;

    new-instance v7, Landroid/os/WorkSource;

    invoke-direct {v7, v14, v0}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    if-nez v22, :cond_5e4

    iget-object v6, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmOpportunisticSet(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Ljava/util/Set;

    move-result-object v6

    .line 3031
    invoke-interface {v6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5e0

    goto :goto_5e4

    :cond_5e0
    move v8, v10

    :goto_5e1
    move-object v6, v0

    move-object v0, v1

    goto :goto_5e7

    :cond_5e4
    :goto_5e4
    move/from16 v8, v23

    goto :goto_5e1

    .line 3027
    :goto_5e7
    const-string v1, "WifiAwareStateManager"

    move-object/from16 v18, v6

    const/4 v6, 0x4

    move-object/from16 v10, v17

    move/from16 v17, v13

    move/from16 v13, v24

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/wifi/InterfaceConflictManager;->manageInterfaceConflictForStateMachine(Ljava/lang/String;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/StateMachine;Lcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;ILandroid/os/WorkSource;Z)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_61b

    const/4 v0, 0x4

    .line 3037
    :try_start_5fa
    invoke-interface {v12, v0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V

    .line 3039
    iget-object v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmAwareMetrics(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareMetrics;

    move-result-object v1

    invoke-virtual {v1, v0, v13, v10, v14}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachStatus(IILjava/lang/String;I)V
    :try_end_606
    .catch Landroid/os/RemoteException; {:try_start_5fa .. :try_end_606} :catch_607

    goto :goto_619

    :catch_607
    move-exception v0

    .line 3042
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "displayUserApprovalDialog user refusal: RemoteException (FYI): "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_619
    :goto_619
    const/4 v8, 0x0

    goto :goto_638

    :cond_61b
    if-nez v0, :cond_619

    .line 3048
    iget-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-object/from16 v6, v18

    move-object/from16 v18, v12

    iget-short v12, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    iget-object v1, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v11, v0

    move-object/from16 v21, v1

    move/from16 v24, v13

    move/from16 v23, v16

    move/from16 v13, v17

    move-object/from16 v16, v6

    move-object/from16 v17, v10

    invoke-static/range {v11 .. v24}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mconnectLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;SIIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLjava/lang/Object;ZZI)Z

    move-result v8

    :cond_638
    :goto_638
    if-nez v8, :cond_63e

    const/4 v1, 0x0

    .line 3406
    iput-short v1, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    goto :goto_649

    .line 3408
    :cond_63e
    iget v0, v2, Landroid/os/Message;->what:I

    invoke-virtual {v3, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object v0, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 3409
    invoke-virtual {v0, v2}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    :goto_649
    return v8

    :pswitch_data_64a
    .packed-switch 0x64
        :pswitch_53a
        :pswitch_530
        :pswitch_51f
        :pswitch_503
        :pswitch_4e3
        :pswitch_4c7
        :pswitch_4a7
        :pswitch_40d
        :pswitch_406
        :pswitch_3f7
        :pswitch_85
        :pswitch_3d4
        :pswitch_85
        :pswitch_3cb
        :pswitch_3b9
        :pswitch_3a7
        :pswitch_356
        :pswitch_302
        :pswitch_290
        :pswitch_217
        :pswitch_20f
        :pswitch_1de
        :pswitch_1cf
        :pswitch_1c4
        :pswitch_1a5
        :pswitch_176
        :pswitch_13b
        :pswitch_10d
        :pswitch_e5
        :pswitch_d1
        :pswitch_bd
        :pswitch_9f
        :pswitch_99
    .end packed-switch
.end method

.method private processNotification(Landroid/os/Message;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2702
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v2

    const-string v3, "WifiAwareStateManager"

    if-eqz v2, :cond_1f

    .line 2703
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "processNotification: msg="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2706
    :cond_1f
    iget v2, v1, Landroid/os/Message;->arg1:I

    const-string v4, " - no such queued send command (timed-out?)"

    const-string v5, "tag"

    const-string v6, "nonce"

    const-string v7, "pairing_type"

    const-string v8, "pairing_request_id"

    const-string v9, "ssi_data"

    const-string v10, "bootstrapping_request_id"

    const/4 v11, 0x0

    const-string v12, "message"

    const-string v13, "req_instance_id"

    const-string v14, "mac_address"

    packed-switch v2, :pswitch_data_3d6

    .line 2968
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "processNotification: this isn\'t a NOTIFICATION -- msg="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2963
    :pswitch_4b
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "session_id"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 2964
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRangingResultsReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Ljava/util/List;I)V

    return-void

    .line 2957
    :pswitch_5f
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 2958
    const-string v2, "suspension_mode"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 2959
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSuspensionModeChangedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Z)V

    return-void

    .line 2936
    :pswitch_6f
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    .line 2937
    iget v5, v1, Landroid/os/Message;->arg2:I

    .line 2938
    invoke-virtual {v2, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 2939
    const-string v1, "bootstrapping_response_state"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 2940
    const-string v1, "bootstrapping_come_back_delay"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 2942
    const-string v1, "bootstrapping_come_back_cookie"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v8

    .line 2944
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static/range {v3 .. v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monBootStrappingConfirmReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;IIII[B)Z

    move-result v1

    if-eqz v1, :cond_308

    .line 2947
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mBootstrappingConfirmTimeoutMessages:Landroid/util/SparseArray;

    .line 2948
    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v1, :cond_308

    .line 2950
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mBootstrappingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v0, v4}, Landroid/util/SparseArray;->remove(I)V

    .line 2951
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    return-void

    .line 2904
    :pswitch_a6
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    .line 2905
    iget v1, v1, Landroid/os/Message;->arg2:I

    .line 2906
    invoke-virtual {v2, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 2907
    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 2908
    invoke-virtual {v2, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v18

    .line 2909
    const-string v3, "bootstrapping_method"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 2910
    invoke-virtual {v2, v9}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v21

    .line 2912
    iget-object v15, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move/from16 v16, v1

    invoke-static/range {v15 .. v21}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monBootstrappingRequestReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[BII[B)V

    return-void

    .line 2917
    :pswitch_ca
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    .line 2918
    iget v12, v1, Landroid/os/Message;->arg2:I

    .line 2919
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v15, v1

    check-cast v15, Lcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;

    .line 2920
    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 2921
    const-string v1, "pairing_accept"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    .line 2922
    const-string v1, "pairing_cache"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v14

    .line 2923
    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 2924
    iget-object v9, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static/range {v9 .. v15}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monPairingConfirmReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)Z

    move-result v1

    if-eqz v1, :cond_308

    .line 2927
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v1, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v1, :cond_308

    .line 2929
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v0, v10}, Landroid/util/SparseArray;->remove(I)V

    .line 2930
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    return-void

    .line 2891
    :pswitch_104
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    .line 2892
    iget v1, v1, Landroid/os/Message;->arg2:I

    .line 2893
    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 2894
    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 2895
    invoke-virtual {v2, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v18

    .line 2896
    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 2897
    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v21

    .line 2898
    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v22

    .line 2899
    iget-object v15, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move/from16 v16, v1

    invoke-static/range {v15 .. v22}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monPairingRequestReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[BII[B[B)V

    return-void

    .line 2745
    :pswitch_12a
    iget v2, v1, Landroid/os/Message;->arg2:I

    .line 2746
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 2747
    invoke-virtual {v1, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 2748
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v2, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMatchExpiredLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II)V

    return-void

    .line 2885
    :pswitch_13a
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    .line 2886
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 2887
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "ndp_ids"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getIntegerArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 2885
    invoke-virtual {v0, v2, v3, v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathSchedUpdate([BLjava/util/List;Ljava/util/List;)V

    return-void

    .line 2873
    :pswitch_158
    iget v1, v1, Landroid/os/Message;->arg2:I

    .line 2874
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 2880
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-eqz v2, :cond_17a

    .line 2876
    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->delete(I)V

    .line 2877
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mcleanupNdi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    .line 2878
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathTerminated(I)V

    goto :goto_17f

    .line 2880
    :cond_17a
    iget-object v2, v3, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->onDataPathEnd(I)V

    .line 2882
    :goto_17f
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$msendAwareResourcesChangedBroadcast(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void

    .line 2855
    :pswitch_185
    iget v2, v1, Landroid/os/Message;->arg2:I

    .line 2856
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v3

    .line 2857
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "success_flag"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 2858
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "status_code"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 2859
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    invoke-virtual {v6, v12}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v6

    .line 2860
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v7, v1

    check-cast v7, Ljava/util/List;

    .line 2861
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static/range {v1 .. v7}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monDataPathConfirmLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[BZI[BLjava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_308

    .line 2864
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    if-eqz v1, :cond_308

    .line 2866
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 2867
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    return-void

    .line 2847
    :pswitch_1cb
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 2848
    iget v3, v1, Landroid/os/Message;->arg2:I

    .line 2849
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v4

    .line 2850
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v1

    .line 2851
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v3, v4, v2, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monDataPathRequestLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[BI[B)V

    return-void

    .line 2807
    :pswitch_1eb
    iget v2, v1, Landroid/os/Message;->arg2:I

    int-to-short v2, v2

    .line 2808
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 2809
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 2810
    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v6

    if-eqz v6, :cond_21b

    .line 2811
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "NOTIFICATION_TYPE_ON_MESSAGE_SEND_FAIL: sentMessage="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21b
    if-nez v5, :cond_232

    .line 2815
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processNotification: NOTIFICATION_TYPE_ON_MESSAGE_SEND_FAIL: transactionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2820
    :cond_232
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2821
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->updateSendMessageTimeout()V

    .line 2823
    invoke-virtual {v5}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    .line 2824
    const-string v6, "retry_count"

    invoke-virtual {v4, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_290

    const/16 v7, 0x9

    if-ne v1, v7, :cond_290

    .line 2826
    iget-object v7, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v7}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v7

    if-eqz v7, :cond_277

    .line 2827
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "NOTIFICATION_TYPE_ON_MESSAGE_SEND_FAIL: transactionId="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", reason="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": retransmitting - retryCount="

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2832
    :cond_277
    invoke-virtual {v5}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v1, v6, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2835
    invoke-virtual {v5}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "message_arrival_seq"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 2837
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v2, v1, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_295

    .line 2839
    :cond_290
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2, v5, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageSendFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    .line 2841
    :goto_295
    iput-boolean v11, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 2842
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void

    .line 2785
    :pswitch_29d
    iget v1, v1, Landroid/os/Message;->arg2:I

    int-to-short v1, v1

    .line 2786
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .line 2787
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v5

    if-eqz v5, :cond_2c5

    .line 2788
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "NOTIFICATION_TYPE_ON_MESSAGE_SEND_SUCCESS: queuedSendCommand="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2c5
    if-nez v2, :cond_2dc

    .line 2792
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "processNotification: NOTIFICATION_TYPE_ON_MESSAGE_SEND_SUCCESS: transactionId="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2ed

    .line 2797
    :cond_2dc
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2798
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->updateSendMessageTimeout()V

    .line 2799
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageSendSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)V

    .line 2801
    :goto_2ed
    iput-boolean v11, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 2802
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void

    .line 2769
    :pswitch_2f5
    iget v1, v1, Landroid/os/Message;->arg2:I

    .line 2777
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monAwareDownLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    if-eqz v1, :cond_308

    .line 2779
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1, v11}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$msendAwareStateChangedBroadcast(Lcom/android/server/wifi/aware/WifiAwareStateManager;Z)V

    .line 2780
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->releaseAwareInterface()V

    :cond_308
    return-void

    .line 2760
    :pswitch_309
    iget v2, v1, Landroid/os/Message;->arg2:I

    .line 2761
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 2762
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v4

    .line 2763
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v1

    .line 2765
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v2, v3, v4, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageReceivedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[B[B)V

    return-void

    .line 2752
    :pswitch_329
    iget v2, v1, Landroid/os/Message;->arg2:I

    .line 2753
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 2754
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "session_type"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 2756
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v2, v1, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSessionTerminatedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;IZI)V

    return-void

    .line 2721
    :pswitch_343
    iget v2, v1, Landroid/os/Message;->arg2:I

    .line 2722
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    .line 2723
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 2724
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v7

    .line 2725
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    .line 2726
    invoke-virtual {v4, v9}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v8

    .line 2727
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v9, "filter_data"

    invoke-virtual {v4, v9}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v9

    .line 2728
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v10, "ranging_indication"

    invoke-virtual {v4, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 2729
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v11, "range_mm"

    invoke-virtual {v4, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 2730
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v12, "cipher_suite"

    invoke-virtual {v4, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 2731
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v13, "scid"

    invoke-virtual {v4, v13}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v13

    .line 2732
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v14

    .line 2733
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v15

    .line 2734
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "pairing_config"

    .line 2735
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Landroid/net/wifi/aware/AwarePairingConfig;

    .line 2737
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v4, "vendor_data"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v17

    .line 2739
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move v5, v2

    move v6, v3

    invoke-static/range {v4 .. v17}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMatchLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;II[B[B[BIII[B[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V

    return-void

    .line 2714
    :pswitch_3bf
    iget v2, v1, Landroid/os/Message;->arg2:I

    .line 2715
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, [B

    .line 2717
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v2, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monClusterChangeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;I[B)V

    return-void

    .line 2708
    :pswitch_3cb
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, [B

    .line 2710
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInterfaceAddressChangeLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;[B)V

    return-void

    nop

    :pswitch_data_3d6
    .packed-switch 0x12d
        :pswitch_3cb
        :pswitch_3bf
        :pswitch_343
        :pswitch_329
        :pswitch_309
        :pswitch_2f5
        :pswitch_29d
        :pswitch_1eb
        :pswitch_1cb
        :pswitch_185
        :pswitch_158
        :pswitch_13a
        :pswitch_12a
        :pswitch_104
        :pswitch_ca
        :pswitch_a6
        :pswitch_6f
        :pswitch_5f
        :pswitch_4b
    .end packed-switch
.end method

.method private processResponse(Landroid/os/Message;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 3416
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v2

    const-string v3, "WifiAwareStateManager"

    if-eqz v2, :cond_1f

    .line 3417
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "processResponse: msg="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3420
    :cond_1f
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    const/4 v4, 0x0

    if-nez v2, :cond_38

    .line 3421
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "processResponse: no existing command stored!? msg="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 3422
    iput-short v4, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    return-void

    .line 3427
    :cond_38
    iget v5, v1, Landroid/os/Message;->arg1:I

    const-string v6, "session_type"

    const-string v7, "message_arrival_seq"

    const-string v8, "send_message"

    const-string v9, "pairing_type"

    const-wide/16 v10, 0x4e20

    const-string v12, "success_flag"

    const-string v13, "status_code"

    packed-switch v5, :pswitch_data_3c6

    .line 3641
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "processResponse: this isn\'t a RESPONSE -- msg="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3552
    :pswitch_5d
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3553
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 3554
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 3553
    invoke-static {v2, v3, v5, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monPairingEndResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto/16 :goto_3ae

    .line 3635
    :pswitch_76
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3636
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 3637
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v3, v5, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monResumeResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto/16 :goto_3ae

    .line 3629
    :pswitch_8f
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3630
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 3631
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v3, v5, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSuspendResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto/16 :goto_3ae

    .line 3624
    :pswitch_a8
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3625
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "RespondToBootstrappingIndication failed, reason: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3ae

    .line 3620
    :pswitch_c3
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRespondToBootStrappingRequestSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)V

    goto/16 :goto_3ae

    .line 3615
    :pswitch_ca
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3616
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiateBootStrappingResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto/16 :goto_3ae

    .line 3600
    :pswitch_db
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 3601
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v3, v5, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiateBootstrappingResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)Z

    move-result v3

    if-eqz v3, :cond_3ae

    .line 3605
    new-instance v12, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v14

    const/16 v18, 0x0

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    const-string v15, "WifiAwareStateManager HAL Pairing Confirm Timeout"

    const/16 v16, 0x8

    move/from16 v17, v2

    move-object/from16 v19, v3

    invoke-direct/range {v12 .. v19}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;IIILjava/lang/Object;)V

    .line 3608
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mBootstrappingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3609
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, v10

    invoke-virtual {v12, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    goto/16 :goto_3ae

    .line 3595
    :pswitch_117
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3596
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRespondToPairingIndicationResponseFail(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto/16 :goto_3ae

    .line 3580
    :pswitch_128
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRespondToPairingIndicationResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)Z

    move-result v2

    if-eqz v2, :cond_3ae

    .line 3583
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "pairing_request_id"

    .line 3584
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 3585
    new-instance v12, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v14

    .line 3587
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    const-string v15, "WifiAwareStateManager HAL Pairing Confirm Timeout"

    const/16 v16, 0x7

    invoke-direct/range {v12 .. v18}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;III)V

    move/from16 v2, v17

    .line 3588
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3589
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, v10

    invoke-virtual {v12, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    goto/16 :goto_3ae

    .line 3575
    :pswitch_168
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3576
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiatePairingResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto/16 :goto_3ae

    .line 3561
    :pswitch_179
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 3562
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v3, v5, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiatePairingResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)Z

    move-result v3

    if-eqz v3, :cond_3ae

    .line 3565
    new-instance v12, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v14

    .line 3567
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v18

    const-string v15, "WifiAwareStateManager HAL Pairing Confirm Timeout"

    const/16 v16, 0x7

    move/from16 v17, v2

    invoke-direct/range {v12 .. v18}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;III)V

    .line 3568
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mPairingConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3569
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, v10

    invoke-virtual {v12, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    goto/16 :goto_3ae

    .line 3557
    :pswitch_1b7
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3558
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monDisableResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto/16 :goto_3ae

    .line 3546
    :pswitch_1c8
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3547
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 3548
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 3547
    invoke-static {v2, v3, v5, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monEndPathEndResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto/16 :goto_3ae

    .line 3530
    :pswitch_1e1
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3531
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 3532
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 3531
    invoke-static {v2, v3, v5, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRespondToDataPathSetupRequestResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)Z

    move-result v2

    if-eqz v2, :cond_3ae

    .line 3535
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "ndp_id"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 3536
    new-instance v12, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v14

    const-string v15, "WifiAwareStateManager HAL Data Path Confirm Timeout"

    const/16 v16, 0x6

    invoke-direct/range {v12 .. v17}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;II)V

    move/from16 v2, v17

    .line 3539
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3540
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, v10

    invoke-virtual {v12, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    goto/16 :goto_3ae

    .line 3526
    :pswitch_22b
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3527
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiateDataPathResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto/16 :goto_3ae

    .line 3511
    :pswitch_23c
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 3512
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v3, v5, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiateDataPathResponseSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)Z

    move-result v3

    if-eqz v3, :cond_3ae

    .line 3515
    new-instance v12, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v14

    const-string v15, "WifiAwareStateManager HAL Data Path Confirm Timeout"

    const/16 v16, 0x6

    move/from16 v17, v2

    invoke-direct/range {v12 .. v17}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;II)V

    .line 3518
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mDataPathConfirmTimeoutMessages:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3519
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v2, v10

    invoke-virtual {v12, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    .line 3521
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$msendAwareResourcesChangedBroadcast(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    goto/16 :goto_3ae

    .line 3505
    :pswitch_277
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3506
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 3507
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 3506
    invoke-static {v2, v3, v5, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monDeleteDataPathInterfaceResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto/16 :goto_3ae

    .line 3499
    :pswitch_290
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3500
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    .line 3501
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 3500
    invoke-static {v2, v3, v5, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monCreateDataPathInterfaceResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto/16 :goto_3ae

    .line 3495
    :pswitch_2a9
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/aware/Capabilities;

    invoke-static {v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monCapabilitiesUpdatedResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/Capabilities;)V

    goto/16 :goto_3ae

    .line 3470
    :pswitch_2b4
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v2

    if-eqz v2, :cond_2c1

    .line 3471
    const-string v2, "processResponse: ON_MESSAGE_SEND_QUEUED_FAIL - blocking!"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3473
    :cond_2c1
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3474
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    const/16 v5, 0xb

    const/4 v6, 0x1

    if-ne v4, v5, :cond_309

    .line 3477
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 3479
    iget-object v7, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v7, v5, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3480
    iput-boolean v6, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 3482
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v2

    if-eqz v2, :cond_3ae

    .line 3483
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "processResponse: ON_MESSAGE_SEND_QUEUED_FAIL - arrivalSeq="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " -- blocking"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3ae

    .line 3487
    :cond_309
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3, v2, v6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageSendFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    .line 3488
    iget-boolean v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    if-nez v2, :cond_3ae

    .line 3489
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    goto/16 :goto_3ae

    .line 3452
    :pswitch_319
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .line 3454
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "message_queue_time"

    .line 3455
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 3454
    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 3456
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    iget-short v6, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-interface {v5, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3457
    invoke-direct {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->updateSendMessageTimeout()V

    .line 3458
    iget-boolean v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    if-nez v5, :cond_347

    .line 3459
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    .line 3462
    :cond_347
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v5

    if-eqz v5, :cond_3ae

    .line 3463
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "processResponse: ON_MESSAGE_SEND_QUEUED_SUCCESS - arrivalSeq="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3464
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3463
    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3ae

    .line 3445
    :pswitch_369
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3446
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 3448
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v3, v5, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSessionConfigFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    goto :goto_3ae

    .line 3438
    :pswitch_381
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 3439
    invoke-virtual {v1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 3441
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v5, v6, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSessionConfigSuccessLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;BZ)V

    goto :goto_3ae

    .line 3432
    :pswitch_399
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 3434
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-static {v2, v3, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monConfigFailedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    goto :goto_3ae

    .line 3429
    :pswitch_3a9
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v3, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monConfigCompletedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;)V

    .line 3644
    :cond_3ae
    :goto_3ae
    iget v1, v1, Landroid/os/Message;->arg1:I

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_3c5

    const/16 v2, 0xc9

    if-eq v1, v2, :cond_3c5

    .line 3647
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    iget v0, v0, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmStartTime(Lcom/android/server/wifi/aware/WifiAwareStateManager;)J

    move-result-wide v2

    invoke-static {v1, v0, v4, v2, v3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mrecordHalApiCall(Lcom/android/server/wifi/aware/WifiAwareStateManager;IIJ)V

    :cond_3c5
    return-void

    :pswitch_data_3c6
    .packed-switch 0xc8
        :pswitch_3a9
        :pswitch_399
        :pswitch_381
        :pswitch_369
        :pswitch_319
        :pswitch_2b4
        :pswitch_2a9
        :pswitch_290
        :pswitch_277
        :pswitch_23c
        :pswitch_22b
        :pswitch_1e1
        :pswitch_1c8
        :pswitch_1b7
        :pswitch_179
        :pswitch_168
        :pswitch_128
        :pswitch_117
        :pswitch_db
        :pswitch_ca
        :pswitch_c3
        :pswitch_a8
        :pswitch_8f
        :pswitch_76
        :pswitch_5d
    .end packed-switch
.end method

.method private processSendMessageTimeout()V
    .registers 14

    .line 3803
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_39

    .line 3804
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "processSendMessageTimeout: mHostQueuedSendMessages.size()="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    .line 3805
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mFwQueuedSendMessages.size()="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    .line 3806
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mSendQueueBlocked="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3804
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3816
    :cond_39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 3817
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x1

    move v5, v4

    .line 3818
    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_b4

    .line 3819
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 3820
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Short;

    invoke-virtual {v8}, Ljava/lang/Short;->shortValue()S

    move-result v8

    .line 3821
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Message;

    .line 3822
    invoke-virtual {v6}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v9

    const-string v10, "message_queue_time"

    invoke-virtual {v9, v10}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    if-nez v5, :cond_79

    const-wide/16 v11, 0x2710

    add-long/2addr v11, v9

    cmp-long v5, v11, v2

    if-gtz v5, :cond_b4

    .line 3825
    :cond_79
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v5

    if-eqz v5, :cond_aa

    .line 3826
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v11, "processSendMessageTimeout: expiring - transactionId="

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", message="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", due to messageEnqueueTime="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", currentTime="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3831
    :cond_aa
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v5, v6, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageSendFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    .line 3832
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    move v5, v7

    goto :goto_49

    .line 3838
    :cond_b4
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->updateSendMessageTimeout()V

    .line 3839
    iput-boolean v7, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 3840
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void
.end method

.method private processTimeout(Landroid/os/Message;)V
    .registers 7

    .line 3652
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_1b

    .line 3653
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "processTimeout: msg="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3656
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    const/4 v2, 0x0

    if-nez v0, :cond_34

    .line 3657
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "processTimeout: no existing command stored!? msg="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 3658
    iput-short v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    return-void

    .line 3665
    :cond_34
    iget v3, p1, Landroid/os/Message;->arg1:I

    const/4 v4, 0x1

    packed-switch v3, :pswitch_data_e4

    .line 3775
    :pswitch_3a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "processTimeout: this isn\'t a COMMAND -- msg="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :pswitch_4b
    return-void

    .line 3706
    :pswitch_4c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiateBootStrappingResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    return-void

    .line 3701
    :pswitch_52
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRespondToPairingIndicationResponseFail(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    return-void

    .line 3696
    :pswitch_58
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiatePairingResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    return-void

    .line 3772
    :pswitch_5e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monDisableResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    return-void

    .line 3768
    :pswitch_64
    const-string p0, "processTimeout: COMMAND_TYPE_RELEASE_AWARE - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3764
    :pswitch_6a
    const-string p0, "processTimeout: COMMAND_TYPE_GET_AWARE - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3759
    :pswitch_70
    const-string p0, "processTimeout: COMMAND_TYPE_DELAYED_INITIALIZATION - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3714
    :pswitch_76
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "send_message"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Message;

    .line 3716
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0, p1, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monMessageSendFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    .line 3717
    iput-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 3718
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mtransmitNextMessage(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void

    .line 3753
    :pswitch_8f
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v2, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monEndPathEndResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    return-void

    .line 3749
    :pswitch_95
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v2, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monRespondToDataPathSetupRequestResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)Z

    return-void

    .line 3745
    :pswitch_9b
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monInitiateDataPathResponseFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    return-void

    .line 3741
    :pswitch_a1
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v2, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monDeleteDataPathInterfaceResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    return-void

    .line 3737
    :pswitch_a7
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v2, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monCreateDataPathInterfaceResponseLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    return-void

    .line 3732
    :pswitch_ad
    const-string p0, "processTimeout: DELETE_ALL_DATA_PATH_INTERFACES - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3728
    :pswitch_b3
    const-string p0, "processTimeout: GET_CAPABILITIES timed-out - strange will try again when next enabled!?"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3725
    :pswitch_b9
    const-string p0, "processTimeout: DISABLE_USAGE - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3722
    :pswitch_bf
    const-string p0, "processTimeout: ENABLE_USAGE - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3692
    :pswitch_c5
    const-string p0, "processTimeout: ENQUEUE_SEND_MESSAGE - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3687
    :pswitch_cb
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSessionConfigFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    return-void

    .line 3682
    :pswitch_d1
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v4, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monSessionConfigFailLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;ZI)V

    return-void

    .line 3677
    :pswitch_d7
    const-string p0, "processTimeout: TERMINATE_SESSION - shouldn\'t be waiting!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3674
    :pswitch_dd
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0, v0, v4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$monConfigFailedLocal(Lcom/android/server/wifi/aware/WifiAwareStateManager;Landroid/os/Message;I)V

    return-void

    nop

    :pswitch_data_e4
    .packed-switch 0x64
        :pswitch_dd
        :pswitch_dd
        :pswitch_d7
        :pswitch_d1
        :pswitch_d1
        :pswitch_cb
        :pswitch_cb
        :pswitch_c5
        :pswitch_bf
        :pswitch_b9
        :pswitch_3a
        :pswitch_b3
        :pswitch_3a
        :pswitch_ad
        :pswitch_a7
        :pswitch_a1
        :pswitch_9b
        :pswitch_95
        :pswitch_8f
        :pswitch_76
        :pswitch_dd
        :pswitch_70
        :pswitch_6a
        :pswitch_64
        :pswitch_5e
        :pswitch_58
        :pswitch_52
        :pswitch_4c
        :pswitch_4b
        :pswitch_3a
        :pswitch_3a
        :pswitch_4b
    .end packed-switch
.end method

.method private updateSendMessageTimeout()V
    .registers 5

    .line 3781
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 3782
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateSendMessageTimeout: mHostQueuedSendMessages.size()="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    .line 3783
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mFwQueuedSendMessages.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    .line 3784
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSendQueueBlocked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3782
    const-string v1, "WifiAwareStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3787
    :cond_39
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 3788
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    .line 3793
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 3794
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendMessageTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    .line 3795
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "message_queue_time"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    add-long/2addr v0, v2

    .line 3794
    invoke-virtual {p0, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    return-void

    .line 3798
    :cond_62
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendMessageTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 3908
    const-string v0, "WifiAwareStateMachine:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3909
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mNextTransactionId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextTransactionId:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3910
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mNextSessionId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mNextSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3911
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mCurrentCommand: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3912
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mCurrentTransaction: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-short v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3913
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mSendQueueBlocked: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3914
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mSendArrivalSequenceCounter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendArrivalSequenceCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3915
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mHostQueuedSendMessages: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3916
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "  mFwQueuedSendMessages: ["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3917
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  NDI interface:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmNdiName(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3918
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  Active NDPs"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3919
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 12

    .line 3863
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3864
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x2

    if-eq v1, v2, :cond_13

    if-eq v1, v3, :cond_13

    if-eq v1, v5, :cond_13

    if-ne v1, v4, :cond_1c

    .line 3867
    :cond_13
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3871
    :cond_1c
    iget v1, p1, Landroid/os/Message;->what:I

    if-eq v1, v5, :cond_22

    if-ne v1, v4, :cond_27

    :cond_22
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentCommand:Landroid/os/Message;

    if-eqz v2, :cond_27

    goto :goto_28

    :cond_27
    move-object v2, p1

    .line 3875
    :goto_28
    const-string v6, ")"

    if-eq v1, v3, :cond_30

    if-eq v1, v5, :cond_30

    if-ne v1, v4, :cond_85

    .line 3878
    :cond_30
    iget v1, v2, Landroid/os/Message;->arg1:I

    const/16 v7, 0x64

    const-string v8, "("

    const-string v9, " caller="

    if-ne v1, v7, :cond_5e

    .line 3879
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3880
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v7, "calling_package"

    invoke-virtual {v1, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3881
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3882
    invoke-virtual {v2}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "uid"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3883
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_85

    .line 3885
    :cond_5e
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmClients(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, v2, Landroid/os/Message;->arg2:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareClientState;

    if-eqz v1, :cond_85

    .line 3887
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3888
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3889
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3890
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3891
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3895
    :cond_85
    :goto_85
    iget v1, p1, Landroid/os/Message;->what:I

    const-string v2, " (Transaction ID="

    if-ne v1, v3, :cond_9b

    iget-short v3, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    if-eqz v3, :cond_9b

    .line 3897
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mCurrentTransactionId:S

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_aa

    :cond_9b
    if-eq v1, v5, :cond_9f

    if-ne v1, v4, :cond_aa

    .line 3900
    :cond_9f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3903
    :cond_aa
    :goto_aa
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 3

    const/4 p0, -0x4

    if-eq p1, p0, :cond_128

    const/4 p0, -0x3

    if-eq p1, p0, :cond_125

    const/16 p0, 0x6f

    if-eq p1, p0, :cond_122

    packed-switch p1, :pswitch_data_12c

    packed-switch p1, :pswitch_data_140

    packed-switch p1, :pswitch_data_158

    packed-switch p1, :pswitch_data_184

    packed-switch p1, :pswitch_data_1ba

    .line 2477
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "unknown message what: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareStateManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2478
    const-string p0, "<unknown>"

    return-object p0

    .line 2465
    :pswitch_2f
    const-string p0, "NOTIFICATION_TYPE_ON_SUSPENSION_MODE_CHANGED"

    return-object p0

    .line 2463
    :pswitch_32
    const-string p0, "NOTIFICATION_TYPE_ON_BOOTSTRAPPING_CONFIRM"

    return-object p0

    .line 2461
    :pswitch_35
    const-string p0, "NOTIFICATION_TYPE_ON_BOOTSTRAPPING_REQUEST"

    return-object p0

    .line 2459
    :pswitch_38
    const-string p0, "NOTIFICATION_TYPE_ON_PAIRING_CONFIRM"

    return-object p0

    .line 2458
    :pswitch_3b
    const-string p0, "NOTIFICATION_TYPE_ON_PAIRING_REQUEST"

    return-object p0

    .line 2457
    :pswitch_3e
    const-string p0, "NOTIFICATION_TYPE_MATCH_EXPIRED"

    return-object p0

    .line 2456
    :pswitch_41
    const-string p0, "NOTIFICATION_TYPE_ON_DATA_PATH_SCHED_UPDATE"

    return-object p0

    .line 2454
    :pswitch_44
    const-string p0, "NOTIFICATION_TYPE_ON_DATA_PATH_END"

    return-object p0

    .line 2453
    :pswitch_47
    const-string p0, "NOTIFICATION_TYPE_ON_DATA_PATH_CONFIRM"

    return-object p0

    .line 2451
    :pswitch_4a
    const-string p0, "NOTIFICATION_TYPE_ON_DATA_PATH_REQUEST"

    return-object p0

    .line 2449
    :pswitch_4d
    const-string p0, "NOTIFICATION_TYPE_ON_MESSAGE_SEND_FAIL"

    return-object p0

    .line 2447
    :pswitch_50
    const-string p0, "NOTIFICATION_TYPE_ON_MESSAGE_SEND_SUCCESS"

    return-object p0

    .line 2445
    :pswitch_53
    const-string p0, "NOTIFICATION_TYPE_AWARE_DOWN"

    return-object p0

    .line 2444
    :pswitch_56
    const-string p0, "NOTIFICATION_TYPE_MESSAGE_RECEIVED"

    return-object p0

    .line 2443
    :pswitch_59
    const-string p0, "NOTIFICATION_TYPE_SESSION_TERMINATED"

    return-object p0

    .line 2442
    :pswitch_5c
    const-string p0, "NOTIFICATION_TYPE_MATCH"

    return-object p0

    .line 2441
    :pswitch_5f
    const-string p0, "NOTIFICATION_TYPE_CLUSTER_CHANGE"

    return-object p0

    .line 2440
    :pswitch_62
    const-string p0, "NOTIFICATION_TYPE_INTERFACE_CHANGE"

    return-object p0

    .line 2438
    :pswitch_65
    const-string p0, "RESPONSE_TYPE_ON_END_PAIRING"

    return-object p0

    .line 2437
    :pswitch_68
    const-string p0, "RESPONSE_TYPE_ON_RESUME"

    return-object p0

    .line 2436
    :pswitch_6b
    const-string p0, "RESPONSE_TYPE_ON_SUSPEND"

    return-object p0

    .line 2435
    :pswitch_6e
    const-string p0, "RESPONSE_TYPE_ON_RESPONSE_BOOTSTRAPPING_FAIL"

    return-object p0

    .line 2433
    :pswitch_71
    const-string p0, "RESPONSE_TYPE_ON_RESPONSE_BOOTSTRAPPING_SUCCESS"

    return-object p0

    .line 2431
    :pswitch_74
    const-string p0, "RESPONSE_TYPE_ON_INITIATE_BOOTSTRAPPING_FAIL"

    return-object p0

    .line 2429
    :pswitch_77
    const-string p0, "RESPONSE_TYPE_ON_INITIATE_BOOTSTRAPPING_SUCCESS"

    return-object p0

    .line 2427
    :pswitch_7a
    const-string p0, "RESPONSE_TYPE_ON_RESPONSE_PAIRING_FAIL"

    return-object p0

    .line 2425
    :pswitch_7d
    const-string p0, "RESPONSE_TYPE_ON_RESPONSE_PAIRING_SUCCESS"

    return-object p0

    .line 2423
    :pswitch_80
    const-string p0, "RESPONSE_TYPE_ON_INITIATE_PAIRING_FAIL"

    return-object p0

    .line 2421
    :pswitch_83
    const-string p0, "RESPONSE_TYPE_ON_INITIATE_PAIRING_SUCCESS"

    return-object p0

    .line 2419
    :pswitch_86
    const-string p0, "RESPONSE_TYPE_ON_DISABLE"

    return-object p0

    .line 2418
    :pswitch_89
    const-string p0, "RESPONSE_TYPE_ON_END_DATA_PATH"

    return-object p0

    .line 2417
    :pswitch_8c
    const-string p0, "RESPONSE_TYPE_ON_RESPOND_TO_DATA_PATH_SETUP_REQUEST"

    return-object p0

    .line 2415
    :pswitch_8f
    const-string p0, "RESPONSE_TYPE_ON_INITIATE_DATA_PATH_FAIL"

    return-object p0

    .line 2413
    :pswitch_92
    const-string p0, "RESPONSE_TYPE_ON_INITIATE_DATA_PATH_SUCCESS"

    return-object p0

    .line 2411
    :pswitch_95
    const-string p0, "RESPONSE_TYPE_ON_DELETE_INTERFACE"

    return-object p0

    .line 2410
    :pswitch_98
    const-string p0, "RESPONSE_TYPE_ON_CREATE_INTERFACE"

    return-object p0

    .line 2409
    :pswitch_9b
    const-string p0, "RESPONSE_TYPE_ON_CAPABILITIES_UPDATED"

    return-object p0

    .line 2407
    :pswitch_9e
    const-string p0, "RESPONSE_TYPE_ON_MESSAGE_SEND_QUEUED_FAIL"

    return-object p0

    .line 2405
    :pswitch_a1
    const-string p0, "RESPONSE_TYPE_ON_MESSAGE_SEND_QUEUED_SUCCESS"

    return-object p0

    .line 2403
    :pswitch_a4
    const-string p0, "RESPONSE_TYPE_ON_SESSION_CONFIG_FAIL"

    return-object p0

    .line 2402
    :pswitch_a7
    const-string p0, "RESPONSE_TYPE_ON_SESSION_CONFIG_SUCCESS"

    return-object p0

    .line 2400
    :pswitch_aa
    const-string p0, "RESPONSE_TYPE_ON_CONFIG_FAIL"

    return-object p0

    .line 2399
    :pswitch_ad
    const-string p0, "RESPONSE_TYPE_ON_CONFIG_SUCCESS"

    return-object p0

    .line 2397
    :pswitch_b0
    const-string p0, "COMMAND_TYPE_CREATE_ALL_DATA_PATH_INTERFACES"

    return-object p0

    .line 2395
    :pswitch_b3
    const-string p0, "COMMAND_TYPE_END_PAIRING"

    return-object p0

    .line 2394
    :pswitch_b6
    const-string p0, "COMMAND_TYPE_RESUME_SESSION"

    return-object p0

    .line 2393
    :pswitch_b9
    const-string p0, "COMMAND_TYPE_SUSPEND_SESSION"

    return-object p0

    .line 2392
    :pswitch_bc
    const-string p0, "COMMAND_TYPE_RESPONSE_BOOTSTRAPPING_REQUEST"

    return-object p0

    .line 2390
    :pswitch_bf
    const-string p0, "COMMAND_TYPE_INITIATE_BOOTSTRAPPING_REQUEST"

    return-object p0

    .line 2388
    :pswitch_c2
    const-string p0, "COMMAND_TYPE_RESPONSE_PAIRING_REQUEST"

    return-object p0

    .line 2386
    :pswitch_c5
    const-string p0, "COMMAND_TYPE_INITIATE_PAIRING_REQUEST"

    return-object p0

    .line 2384
    :pswitch_c8
    const-string p0, "COMMAND_TYPE_DISABLE"

    return-object p0

    .line 2383
    :pswitch_cb
    const-string p0, "COMMAND_TYPE_RELEASE_AWARE"

    return-object p0

    .line 2382
    :pswitch_ce
    const-string p0, "COMMAND_TYPE_GET_AWARE"

    return-object p0

    .line 2381
    :pswitch_d1
    const-string p0, "COMMAND_TYPE_DELAYED_INITIALIZATION"

    return-object p0

    .line 2380
    :pswitch_d4
    const-string p0, "COMMAND_TYPE_RECONFIGURE"

    return-object p0

    .line 2379
    :pswitch_d7
    const-string p0, "COMMAND_TYPE_TRANSMIT_NEXT_MESSAGE"

    return-object p0

    .line 2378
    :pswitch_da
    const-string p0, "COMMAND_TYPE_END_DATA_PATH"

    return-object p0

    .line 2377
    :pswitch_dd
    const-string p0, "COMMAND_TYPE_RESPOND_TO_DATA_PATH_SETUP_REQUEST"

    return-object p0

    .line 2375
    :pswitch_e0
    const-string p0, "COMMAND_TYPE_INITIATE_DATA_PATH_SETUP"

    return-object p0

    .line 2373
    :pswitch_e3
    const-string p0, "COMMAND_TYPE_DELETE_DATA_PATH_INTERFACE"

    return-object p0

    .line 2371
    :pswitch_e6
    const-string p0, "COMMAND_TYPE_CREATE_DATA_PATH_INTERFACE"

    return-object p0

    .line 2369
    :pswitch_e9
    const-string p0, "COMMAND_TYPE_DELETE_ALL_DATA_PATH_INTERFACES"

    return-object p0

    .line 2366
    :pswitch_ec
    const-string p0, "COMMAND_TYPE_DISABLE_USAGE"

    return-object p0

    .line 2365
    :pswitch_ef
    const-string p0, "COMMAND_TYPE_ENABLE_USAGE"

    return-object p0

    .line 2364
    :pswitch_f2
    const-string p0, "COMMAND_TYPE_ENQUEUE_SEND_MESSAGE"

    return-object p0

    .line 2363
    :pswitch_f5
    const-string p0, "COMMAND_TYPE_UPDATE_SUBSCRIBE"

    return-object p0

    .line 2362
    :pswitch_f8
    const-string p0, "COMMAND_TYPE_SUBSCRIBE"

    return-object p0

    .line 2361
    :pswitch_fb
    const-string p0, "COMMAND_TYPE_UPDATE_PUBLISH"

    return-object p0

    .line 2360
    :pswitch_fe
    const-string p0, "COMMAND_TYPE_PUBLISH"

    return-object p0

    .line 2359
    :pswitch_101
    const-string p0, "COMMAND_TYPE_TERMINATE_SESSION"

    return-object p0

    .line 2358
    :pswitch_104
    const-string p0, "COMMAND_TYPE_DISCONNECT"

    return-object p0

    .line 2357
    :pswitch_107
    const-string p0, "COMMAND_TYPE_CONNECT"

    return-object p0

    .line 2475
    :pswitch_10a
    const-string p0, "MESSAGE_TYPE_BOOTSTRAPPING_TIMEOUT"

    return-object p0

    .line 2474
    :pswitch_10d
    const-string p0, "MESSAGE_TYPE_PAIRING_TIMEOUT"

    return-object p0

    .line 2473
    :pswitch_110
    const-string p0, "MESSAGE_TYPE_DATA_PATH_TIMEOUT"

    return-object p0

    .line 2472
    :pswitch_113
    const-string p0, "MESSAGE_TYPE_SEND_MESSAGE_TIMEOUT"

    return-object p0

    .line 2471
    :pswitch_116
    const-string p0, "MESSAGE_TYPE_RESPONSE_TIMEOUT"

    return-object p0

    .line 2470
    :pswitch_119
    const-string p0, "MESSAGE_TYPE_NOTIFICATION"

    return-object p0

    .line 2469
    :pswitch_11c
    const-string p0, "MESSAGE_TYPE_RESPONSE"

    return-object p0

    .line 2468
    :pswitch_11f
    const-string p0, "MESSAGE_TYPE_COMMAND"

    return-object p0

    .line 2367
    :cond_122
    const-string p0, "COMMAND_TYPE_GET_CAPABILITIES"

    return-object p0

    .line 2466
    :cond_125
    const-string p0, "Enter"

    return-object p0

    .line 2467
    :cond_128
    const-string p0, "Exit"

    return-object p0

    nop

    :pswitch_data_12c
    .packed-switch 0x1
        :pswitch_11f
        :pswitch_11c
        :pswitch_119
        :pswitch_116
        :pswitch_113
        :pswitch_110
        :pswitch_10d
        :pswitch_10a
    .end packed-switch

    :pswitch_data_140
    .packed-switch 0x64
        :pswitch_107
        :pswitch_104
        :pswitch_101
        :pswitch_fe
        :pswitch_fb
        :pswitch_f8
        :pswitch_f5
        :pswitch_f2
        :pswitch_ef
        :pswitch_ec
    .end packed-switch

    :pswitch_data_158
    .packed-switch 0x71
        :pswitch_e9
        :pswitch_e6
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_d1
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c5
        :pswitch_c2
        :pswitch_bf
        :pswitch_bc
        :pswitch_b9
        :pswitch_b6
        :pswitch_b3
        :pswitch_b0
    .end packed-switch

    :pswitch_data_184
    .packed-switch 0xc8
        :pswitch_ad
        :pswitch_aa
        :pswitch_a7
        :pswitch_a4
        :pswitch_a1
        :pswitch_9e
        :pswitch_9b
        :pswitch_98
        :pswitch_95
        :pswitch_92
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
        :pswitch_86
        :pswitch_83
        :pswitch_80
        :pswitch_7d
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
    .end packed-switch

    :pswitch_data_1ba
    .packed-switch 0x12d
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
    .end packed-switch
.end method

.method public onAwareDownCleanupSendQueueState()V
    .registers 2

    const/4 v0, 0x0

    .line 2484
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mSendQueueBlocked:Z

    .line 2485
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mHostQueuedSendMessages:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 2486
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->mFwQueuedSendMessages:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method
