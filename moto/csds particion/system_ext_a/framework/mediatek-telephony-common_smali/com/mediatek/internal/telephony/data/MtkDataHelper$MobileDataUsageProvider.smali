.class public Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;
.super Landroid/net/netstats/provider/NetworkStatsProvider;
.source "MtkDataHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkDataHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MobileDataUsageProvider"
.end annotation


# instance fields
.field private blacklist mIfaceSnapshot:Landroid/net/NetworkStats;

.field private blacklist mPhoneId:I

.field private blacklist mToken:I

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;


# direct methods
.method public static synthetic blacklist $r8$lambda$E6TMddiMS7dfm-kCNKmIRLF15Xc(Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->lambda$onRequestStatsUpdate$0(I)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V
    .registers 7
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkDataHelper;
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-direct {p0}, Landroid/net/netstats/provider/NetworkStatsProvider;-><init>()V

    .line 158
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mToken:I

    .line 159
    new-instance v1, Landroid/net/NetworkStats;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3, v0}, Landroid/net/NetworkStats;-><init>(JI)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mIfaceSnapshot:Landroid/net/NetworkStats;

    .line 160
    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mPhoneId:I

    .line 162
    iput p2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mPhoneId:I

    .line 163
    return-void
.end method

.method private synthetic blacklist lambda$onRequestStatsUpdate$0(I)V
    .registers 2
    .param p1, "token"    # I

    .line 167
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->pushMobileDataUsageStats(I)V

    return-void
.end method


# virtual methods
.method public whitelist onRequestStatsUpdate(I)V
    .registers 4
    .param p1, "token"    # I

    .line 166
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmDataUsageHandler(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 167
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmDataUsageHandler(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 169
    :cond_16
    iput p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mToken:I

    .line 170
    return-void
.end method

.method public whitelist onSetAlert(J)V
    .registers 3
    .param p1, "quotaBytes"    # J

    .line 174
    return-void
.end method

.method public whitelist onSetLimit(Ljava/lang/String;J)V
    .registers 4
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "quotaBytes"    # J

    .line 172
    return-void
.end method

.method public blacklist pushMobileDataUsageStats(I)V
    .registers 6
    .param p1, "token"    # I

    .line 177
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmMobileDataUsage(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Landroid/net/NetworkStats;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mPhoneId:I

    aget-object v0, v0, v1

    if-nez v0, :cond_12

    .line 178
    const-string v0, "mMobileDataUsage is null"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 179
    return-void

    .line 181
    :cond_12
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmMobileDataUsage(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Landroid/net/NetworkStats;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mPhoneId:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mIfaceSnapshot:Landroid/net/NetworkStats;

    invoke-virtual {v0, v1}, Landroid/net/NetworkStats;->subtract(Landroid/net/NetworkStats;)Landroid/net/NetworkStats;

    move-result-object v0

    .line 183
    .local v0, "ifaceDiff":Landroid/net/NetworkStats;
    const/4 v1, 0x0

    :try_start_23
    invoke-virtual {p0, p1, v0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->notifyStatsUpdated(ILandroid/net/NetworkStats;Landroid/net/NetworkStats;)V

    .line 184
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mIfaceSnapshot:Landroid/net/NetworkStats;

    invoke-virtual {v1, v0}, Landroid/net/NetworkStats;->add(Landroid/net/NetworkStats;)Landroid/net/NetworkStats;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;->mIfaceSnapshot:Landroid/net/NetworkStats;
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_2e} :catch_2f

    .line 187
    goto :goto_46

    .line 185
    :catch_2f
    move-exception v1

    .line 186
    .local v1, "e":Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot report network stats "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 188
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_46
    return-void
.end method
