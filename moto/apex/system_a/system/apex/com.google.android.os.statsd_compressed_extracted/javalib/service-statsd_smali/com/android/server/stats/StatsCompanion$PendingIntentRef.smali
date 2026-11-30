.class public Lcom/android/server/stats/StatsCompanion$PendingIntentRef;
.super Landroid/os/IPendingIntentRef$Stub;
.source "StatsCompanion.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mPendingIntent:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Landroid/app/PendingIntent;Landroid/content/Context;)V
    .registers 3

    .line 120
    invoke-direct {p0}, Landroid/os/IPendingIntentRef$Stub;-><init>()V

    .line 121
    iput-object p1, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mPendingIntent:Landroid/app/PendingIntent;

    .line 122
    iput-object p2, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public sendActiveConfigsChangedBroadcast([J)V
    .registers 8

    .line 139
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 140
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 141
    const-string v0, "android.app.extra.STATS_ACTIVE_CONFIG_KEYS"

    invoke-virtual {v3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 143
    :try_start_d
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V
    :try_end_17
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_d .. :try_end_17} :catch_18

    return-void

    .line 148
    :catch_18
    const-string p0, "PendingIntentRef"

    const-string p1, "Unable to send active configs changed broadcast using PendingIntent"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendDataBroadcast(J)V
    .registers 9

    .line 127
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 128
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 129
    const-string v0, "android.app.extra.LAST_REPORT_TIME"

    invoke-virtual {v3, v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 131
    :try_start_d
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V
    :try_end_17
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_d .. :try_end_17} :catch_18

    return-void

    .line 133
    :catch_18
    const-string p0, "PendingIntentRef"

    const-string p1, "Unable to send PendingIntent"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendRestrictedMetricsChangedBroadcast([J)V
    .registers 8

    .line 191
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 192
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 193
    const-string v0, "android.app.extra.STATS_RESTRICTED_METRIC_IDS"

    invoke-virtual {v3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[J)Landroid/content/Intent;

    .line 195
    :try_start_d
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object v1, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V
    :try_end_17
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_d .. :try_end_17} :catch_18

    return-void

    .line 203
    :catch_18
    const-string p0, "PendingIntentRef"

    const-string p1, "Unable to send restricted metrics changed broadcast using PendingIntent"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendSubscriberBroadcast(JJJJ[Ljava/lang/String;Landroid/os/StatsDimensionsValueParcel;)V
    .registers 13

    .line 156
    invoke-static {}, Lcom/android/server/stats/StatsCompanion;->enforceStatsdCallingUid()V

    .line 157
    new-instance v0, Landroid/os/StatsDimensionsValue;

    invoke-direct {v0, p10}, Landroid/os/StatsDimensionsValue;-><init>(Landroid/os/StatsDimensionsValueParcel;)V

    .line 158
    new-instance p10, Landroid/content/Intent;

    invoke-direct {p10}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.app.extra.STATS_CONFIG_UID"

    .line 160
    invoke-virtual {p10, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p10

    const-string v1, "android.app.extra.STATS_CONFIG_KEY"

    .line 161
    invoke-virtual {p10, v1, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p3

    const-string p4, "android.app.extra.STATS_SUBSCRIPTION_ID"

    .line 162
    invoke-virtual {p3, p4, p5, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p3

    const-string p4, "android.app.extra.STATS_SUBSCRIPTION_RULE_ID"

    .line 163
    invoke-virtual {p3, p4, p7, p8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p3

    const-string p4, "android.app.extra.STATS_DIMENSIONS_VALUE"

    .line 165
    invoke-virtual {p3, p4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p8

    .line 167
    new-instance p3, Ljava/util/ArrayList;

    array-length p4, p9

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    .line 168
    invoke-static {p9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 169
    const-string p4, "android.app.extra.STATS_BROADCAST_SUBSCRIBER_COOKIES"

    invoke-virtual {p8, p4, p3}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 181
    :try_start_3d
    iget-object p5, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mPendingIntent:Landroid/app/PendingIntent;

    iget-object p6, p0, Lcom/android/server/stats/StatsCompanion$PendingIntentRef;->mContext:Landroid/content/Context;

    const/4 p9, 0x0

    const/4 p10, 0x0

    const/4 p7, 0x1

    invoke-virtual/range {p5 .. p10}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V
    :try_end_47
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_3d .. :try_end_47} :catch_48

    return-void

    .line 183
    :catch_48
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Unable to send using PendingIntent from uid "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "; presumably it had been cancelled."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PendingIntentRef"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
