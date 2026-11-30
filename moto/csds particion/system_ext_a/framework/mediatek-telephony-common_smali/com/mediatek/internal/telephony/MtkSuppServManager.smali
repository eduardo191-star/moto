.class public Lcom/mediatek/internal/telephony/MtkSuppServManager;
.super Ljava/lang/Object;
.source "MtkSuppServManager.java"


# static fields
.field private static final blacklist DBG:Z = true

.field public static final blacklist LOG_TAG:Ljava/lang/String; = "SuppServManager"

.field private static blacklist instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

.field private static blacklist mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

.field private static blacklist mSuppServQueueHelper:Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;


# instance fields
.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private blacklist mPhones:[Lcom/android/internal/telephony/Phone;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 54
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    .line 60
    sput-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServQueueHelper:Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    .line 61
    sput-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mContext:Landroid/content/Context;

    .line 65
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mPhones:[Lcom/android/internal/telephony/Phone;

    .line 66
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/MtkSuppServManager;
    .registers 1

    .line 69
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    return-object v0
.end method

.method public static blacklist getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .registers 3
    .param p0, "phoneId"    # I

    .line 100
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    array-length v0, v0

    if-le v0, p0, :cond_10

    if-ltz p0, :cond_10

    .line 101
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    aget-object v0, v0, p0

    return-object v0

    .line 103
    :cond_10
    const-string v0, "SuppServManager"

    const-string v1, "Get MtkSuppServHelper instance failed!"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    const/4 v0, 0x0

    return-object v0
.end method

.method public static blacklist getSuppServQueueHelper()Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;
    .registers 2

    .line 90
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServQueueHelper:Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    if-eqz v0, :cond_7

    .line 91
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServQueueHelper:Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    return-object v0

    .line 93
    :cond_7
    const-string v0, "SuppServManager"

    const-string v1, "Get MtkSuppServQueueHelper instance failed!"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    const/4 v0, 0x0

    return-object v0
.end method

.method public static blacklist makeSuppServManager(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/MtkSuppServManager;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 73
    if-eqz p0, :cond_35

    if-nez p1, :cond_5

    goto :goto_35

    .line 77
    :cond_5
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    if-nez v0, :cond_2a

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Create MtkSuppServManager singleton instance, phones.length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SuppServManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/MtkSuppServManager;-><init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    sput-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    goto :goto_32

    .line 82
    :cond_2a
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    iput-object p0, v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mContext:Landroid/content/Context;

    .line 83
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    iput-object p1, v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mPhones:[Lcom/android/internal/telephony/Phone;

    .line 85
    :goto_32
    sget-object v0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->instance:Lcom/mediatek/internal/telephony/MtkSuppServManager;

    return-object v0

    .line 74
    :cond_35
    :goto_35
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist supportMdAutoSetupIms()Z
    .registers 4

    .line 140
    const/4 v0, 0x0

    .line 141
    .local v0, "r":Z
    const-string v1, "ro.vendor.md_auto_setup_ims"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 142
    const/4 v0, 0x1

    .line 144
    :cond_10
    return v0
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 3

    .line 134
    const-string v0, "SuppServManager"

    const-string v1, "dispose."

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 136
    .local v0, "looper":Landroid/os/Looper;
    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 137
    return-void
.end method

.method public blacklist init()V
    .registers 8

    .line 109
    const-string v0, "SuppServManager"

    const-string v1, "Initialize MtkSuppServManager!"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MtkSuppServManager"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mHandlerThread:Landroid/os/HandlerThread;

    .line 113
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 114
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 117
    .local v0, "looper":Landroid/os/Looper;
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->supportMdAutoSetupIms()Z

    move-result v1

    if-nez v1, :cond_30

    .line 118
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mPhones:[Lcom/android/internal/telephony/Phone;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->makeSuppServQueueHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    move-result-object v1

    sput-object v1, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServQueueHelper:Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    .line 120
    sget-object v1, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServQueueHelper:Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/MtkSuppServQueueHelper;->init(Landroid/os/Looper;)V

    .line 123
    :cond_30
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    .line 125
    .local v1, "numPhones":I
    new-array v2, v1, [Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    sput-object v2, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    .line 126
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3d
    if-ge v2, v1, :cond_58

    .line 127
    sget-object v3, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    new-instance v4, Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v6, v6, v2

    invoke-direct {v4, v5, v6, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/Phone;Landroid/os/Looper;)V

    aput-object v4, v3, v2

    .line 129
    sget-object v3, Lcom/mediatek/internal/telephony/MtkSuppServManager;->mSuppServHelper:[Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    aget-object v3, v3, v2

    invoke-virtual {v3, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->init(Landroid/os/Looper;)V

    .line 126
    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 131
    .end local v2    # "i":I
    :cond_58
    return-void
.end method
