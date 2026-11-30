.class public Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;
.super Landroid/telephony/data/QualifiedNetworksService;
.source "MtkQualifiedNetworksService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String;

.field private static final blacklist UPDATE_QUALIFIED_NETWORKS:I = 0x1


# direct methods
.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mloge(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    const-class v0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Landroid/telephony/data/QualifiedNetworksService;-><init>()V

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 181
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 185
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return-void
.end method


# virtual methods
.method public whitelist onCreateNetworkAvailabilityProvider(I)Landroid/telephony/data/QualifiedNetworksService$NetworkAvailabilityProvider;
    .registers 4
    .param p1, "slotIndex"    # I

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkQNS create MtkNetworkAvailabilityProvider for slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->log(Ljava/lang/String;)V

    .line 173
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    if-nez v0, :cond_34

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Tried to cellular data service with invalid slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->loge(Ljava/lang/String;)V

    .line 175
    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_34
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;-><init>(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;I)V

    return-object v0
.end method
