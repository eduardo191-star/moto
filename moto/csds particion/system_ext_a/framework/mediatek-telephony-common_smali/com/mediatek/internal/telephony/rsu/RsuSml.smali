.class public Lcom/mediatek/internal/telephony/rsu/RsuSml;
.super Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;
.source "RsuSml.java"


# static fields
.field private static final blacklist FAIL_MD:I = -0x3

.field private static final blacklist RSU_MESSAGE_GET_LOCK_STATUS:I = 0x64

.field private static final blacklist TAG:Ljava/lang/String; = "RsuSml"


# instance fields
.field private blacklist mCi:Lcom/mediatek/internal/telephony/MtkRIL;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mUrcHandler:Landroid/os/Handler;

.field private blacklist mWorker:Landroid/os/HandlerThread;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mlogd(Lcom/mediatek/internal/telephony/rsu/RsuSml;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/rsu/RsuSml;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogi(Lcom/mediatek/internal/telephony/rsu/RsuSml;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/rsu/RsuSml;->logi(Ljava/lang/String;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 85
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;-><init>()V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mWorker:Landroid/os/HandlerThread;

    .line 77
    iput-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mUrcHandler:Landroid/os/Handler;

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initialize RsuSml: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/rsu/RsuSml;->logi(Ljava/lang/String;)V

    .line 88
    iput-object p1, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mContext:Landroid/content/Context;

    .line 89
    const/4 v0, 0x0

    aget-object v0, p2, v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 90
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RsuWorker"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mWorker:Landroid/os/HandlerThread;

    .line 91
    iget-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mWorker:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 92
    new-instance v0, Lcom/mediatek/internal/telephony/rsu/RsuSml$1;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mWorker:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/rsu/RsuSml$1;-><init>(Lcom/mediatek/internal/telephony/rsu/RsuSml;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mUrcHandler:Landroid/os/Handler;

    .line 119
    return-void
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RSU-SIMLOCK] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RsuSml"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RSU-SIMLOCK] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RsuSml"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-void
.end method


# virtual methods
.method public blacklist remoteSimlockGetSimlockStatusEx(Ljava/lang/Object;)I
    .registers 9
    .param p1, "cb"    # Ljava/lang/Object;

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "remoteSimlockGetSimlockStatusEx mCi = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/rsu/RsuSml;->logd(Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_40

    .line 135
    const/16 v0, 0xc8

    .line 136
    .local v0, "RSU_OP_COMMON":I
    const/4 v1, 0x4

    .line 137
    .local v1, "RSU_COMMON_REQUEST_GET_LOCK_STATUS":I
    new-instance v2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;-><init>()V

    .line 138
    .local v2, "rri":Lcom/mediatek/internal/telephony/rsu/RsuRequestData;
    const/16 v3, 0xc8

    iput v3, v2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->opId:I

    .line 139
    const/4 v3, 0x4

    iput v3, v2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->requestId:I

    .line 140
    const-string v3, ""

    iput-object v3, v2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->data:Ljava/lang/String;

    .line 141
    iput-object v3, v2, Lcom/mediatek/internal/telephony/rsu/RsuRequestData;->reserveString1:Ljava/lang/String;

    .line 142
    iget-object v3, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/rsu/RsuSml;->mUrcHandler:Landroid/os/Handler;

    .line 143
    const/16 v5, 0x64

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v6, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 142
    invoke-virtual {v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->sendRsuRequest(Lcom/mediatek/internal/telephony/rsu/RsuRequestData;Landroid/os/Message;)V

    .line 144
    return v6

    .line 147
    .end local v0    # "RSU_OP_COMMON":I
    .end local v1    # "RSU_COMMON_REQUEST_GET_LOCK_STATUS":I
    .end local v2    # "rri":Lcom/mediatek/internal/telephony/rsu/RsuRequestData;
    :cond_40
    const/4 v0, 0x1

    return v0
.end method
