.class public Lcom/mediatek/internal/telephony/data/IwlanDataService;
.super Landroid/telephony/data/DataService;
.source "IwlanDataService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;
    }
.end annotation


# static fields
.field private static final blacklist APN_UNTHROTTLED:I = 0x7

.field private static final blacklist CANCEL_HANDOVER:I = 0x6

.field private static final blacklist DATA_CALL_LIST_CHANGED:I = 0x4

.field private static final blacklist DBG:Z = true

.field private static final blacklist DEACTIVATE_DATA_ALL_COMPLETE:I = 0x2

.field private static final blacklist REQUEST_DATA_CALL_LIST_COMPLETE:I = 0x3

.field private static final blacklist SETUP_DATA_CALL_COMPLETE:I = 0x1

.field private static final blacklist START_HANDOVER:I = 0x5

.field private static final blacklist TAG:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mloge(Lcom/mediatek/internal/telephony/data/IwlanDataService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 69
    const-class v0, Lcom/mediatek/internal/telephony/data/IwlanDataService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/data/IwlanDataService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 68
    invoke-direct {p0}, Landroid/telephony/data/DataService;-><init>()V

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 268
    sget-object v0, Lcom/mediatek/internal/telephony/data/IwlanDataService;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 272
    sget-object v0, Lcom/mediatek/internal/telephony/data/IwlanDataService;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    return-void
.end method


# virtual methods
.method public whitelist onCreateDataServiceProvider(I)Landroid/telephony/data/DataService$DataServiceProvider;
    .registers 5
    .param p1, "slotIndex"    # I

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IWLAN data service created for slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->log(Ljava/lang/String;)V

    .line 260
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_34

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tried to IWLAN data service with invalid slotId "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/IwlanDataService;->loge(Ljava/lang/String;)V

    .line 262
    return-object v1

    .line 264
    :cond_34
    new-instance v0, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;

    invoke-direct {v0, p0, p1, v1}, Lcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider;-><init>(Lcom/mediatek/internal/telephony/data/IwlanDataService;ILcom/mediatek/internal/telephony/data/IwlanDataService$IwlanDataServiceProvider-IA;)V

    return-object v0
.end method
