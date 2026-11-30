.class Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;
.super Landroid/telephony/TelephonyCallback;
.source "NetworkStatsSubscriptionsMonitor.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$DisplayInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RatTypeListener"
.end annotation


# instance fields
.field private volatile mLastCollapsedRatType:I

.field private final mMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

.field private final mSubId:I

.field private final mSubscriberId:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLastCollapsedRatType(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mLastCollapsedRatType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubId(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriberId(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubscriberId:Ljava/lang/String;

    return-object p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;ILjava/lang/String;)V
    .registers 5

    .line 206
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    const/4 v0, 0x0

    .line 201
    iput v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mLastCollapsedRatType:I

    .line 207
    iput p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubId:I

    .line 208
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubscriberId:Ljava/lang/String;

    .line 209
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    return-void
.end method


# virtual methods
.method equalsKey(ILjava/lang/String;)Z
    .registers 4

    .line 243
    iget v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubId:I

    if-ne v0, p1, :cond_e

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubscriberId:Ljava/lang/String;

    invoke-static {p0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public getSubId()I
    .registers 1

    .line 239
    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubId:I

    return p0
.end method

.method public onDisplayInfoChanged(Landroid/telephony/TelephonyDisplayInfo;)V
    .registers 4

    .line 220
    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getNetworkType()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_18

    .line 221
    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getOverrideNetworkType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_16

    .line 222
    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getOverrideNetworkType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_18

    :cond_16
    const/4 p1, -0x2

    goto :goto_1c

    .line 225
    :cond_18
    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getNetworkType()I

    move-result p1

    .line 226
    :goto_1c
    invoke-static {p1}, Landroid/app/usage/NetworkStatsManager;->getCollapsedRatType(I)I

    move-result p1

    .line 227
    iget v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mLastCollapsedRatType:I

    if-ne p1, v0, :cond_25

    return-void

    .line 229
    :cond_25
    sget-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGD:Z

    if-eqz v0, :cond_50

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "subtype changed for sub("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mLastCollapsedRatType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    :cond_50
    iput p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mLastCollapsedRatType:I

    .line 234
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->-$$Nest$fgetmDelegate(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;

    move-result-object p1

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mSubscriberId:Ljava/lang/String;

    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->mLastCollapsedRatType:I

    invoke-interface {p1, v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;->onCollapsedRatTypeChanged(Ljava/lang/String;I)V

    return-void
.end method
