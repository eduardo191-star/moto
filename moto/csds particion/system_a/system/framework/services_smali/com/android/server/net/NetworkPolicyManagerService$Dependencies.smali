.class Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;
.super Ljava/lang/Object;
.source "NetworkPolicyManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/NetworkPolicyManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Dependencies"
.end annotation


# instance fields
.field final mContext:Landroid/content/Context;

.field final mNetworkStatsManager:Landroid/app/usage/NetworkStatsManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 862
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 863
    iput-object p1, p0, Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;->mContext:Landroid/content/Context;

    .line 864
    iget-object v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/NetworkStatsManager;

    iput-object v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;->mNetworkStatsManager:Landroid/app/usage/NetworkStatsManager;

    .line 870
    iget-object v0, p0, Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;->mNetworkStatsManager:Landroid/app/usage/NetworkStatsManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/usage/NetworkStatsManager;->setPollOnOpen(Z)V

    .line 871
    return-void
.end method


# virtual methods
.method getActivateDataSubId()I
    .registers 2

    .line 914
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getActiveDataSubscriptionId()I

    move-result v0

    return v0
.end method

.method getDefaultDataSubId()I
    .registers 2

    .line 909
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    return v0
.end method

.method getNetworkTotalBytes(Landroid/net/NetworkTemplate;JJ)J
    .registers 15
    .param p1, "template"    # Landroid/net/NetworkTemplate;
    .param p2, "start"    # J
    .param p4, "end"    # J

    .line 874
    const-string v0, "getNetworkTotalBytes"

    const-wide/32 v1, 0x200000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 876
    :try_start_8
    iget-object v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;->mNetworkStatsManager:Landroid/app/usage/NetworkStatsManager;

    .line 877
    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-virtual/range {v3 .. v8}, Landroid/app/usage/NetworkStatsManager;->querySummaryForDevice(Landroid/net/NetworkTemplate;JJ)Landroid/app/usage/NetworkStats$Bucket;

    move-result-object v0

    .line 878
    .local v0, "ret":Landroid/app/usage/NetworkStats$Bucket;
    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v3

    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v5
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_19} :catch_20
    .catchall {:try_start_8 .. :try_end_19} :catchall_1e

    add-long/2addr v3, v5

    .line 883
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 878
    return-wide v3

    .line 883
    .end local v0    # "ret":Landroid/app/usage/NetworkStats$Bucket;
    :catchall_1e
    move-exception v0

    goto :goto_3f

    .line 879
    :catch_20
    move-exception v0

    nop

    .line 880
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_22
    const-string v3, "NetworkPolicy"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to read network stats: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_22 .. :try_end_38} :catchall_1e

    .line 881
    nop

    .line 883
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 881
    const-wide/16 v1, 0x0

    return-wide v1

    .line 883
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_3f
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 884
    throw v0
.end method

.method getNetworkUidBytes(Landroid/net/NetworkTemplate;JJ)Ljava/util/List;
    .registers 15
    .param p1, "template"    # Landroid/net/NetworkTemplate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "start"    # J
    .param p4, "end"    # J
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/NetworkTemplate;",
            "JJ)",
            "Ljava/util/List<",
            "Landroid/app/usage/NetworkStats$Bucket;",
            ">;"
        }
    .end annotation

    .line 890
    const-string v0, "getNetworkUidBytes"

    const-wide/32 v1, 0x200000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 891
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 893
    .local v0, "buckets":Ljava/util/List;, "Ljava/util/List<Landroid/app/usage/NetworkStats$Bucket;>;"
    :try_start_d
    iget-object v3, p0, Lcom/android/server/net/NetworkPolicyManagerService$Dependencies;->mNetworkStatsManager:Landroid/app/usage/NetworkStatsManager;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-virtual/range {v3 .. v8}, Landroid/app/usage/NetworkStatsManager;->querySummary(Landroid/net/NetworkTemplate;JJ)Landroid/app/usage/NetworkStats;

    move-result-object v3

    .line 894
    .local v3, "stats":Landroid/app/usage/NetworkStats;
    :goto_16
    invoke-virtual {v3}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 895
    new-instance v4, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {v4}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    .line 896
    .local v4, "bucket":Landroid/app/usage/NetworkStats$Bucket;
    invoke-virtual {v3, v4}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    .line 897
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_27} :catch_2b
    .catchall {:try_start_d .. :try_end_27} :catchall_29

    .line 898
    nop

    .end local v4    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    goto :goto_16

    .line 902
    .end local v3    # "stats":Landroid/app/usage/NetworkStats;
    :catchall_29
    move-exception v3

    goto :goto_4d

    .line 899
    :catch_2b
    move-exception v3

    goto :goto_33

    .line 894
    .restart local v3    # "stats":Landroid/app/usage/NetworkStats;
    :cond_2d
    nop

    .line 902
    .end local v3    # "stats":Landroid/app/usage/NetworkStats;
    nop

    :goto_2f
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 903
    goto :goto_4c

    .line 899
    :goto_33
    nop

    .line 900
    .local v3, "e":Ljava/lang/RuntimeException;
    :try_start_34
    const-string v4, "NetworkPolicy"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to read network stats: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catchall {:try_start_34 .. :try_end_4a} :catchall_29

    .line 902
    nop

    .end local v3    # "e":Ljava/lang/RuntimeException;
    goto :goto_2f

    .line 904
    :goto_4c
    return-object v0

    .line 902
    :goto_4d
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 903
    throw v3
.end method
