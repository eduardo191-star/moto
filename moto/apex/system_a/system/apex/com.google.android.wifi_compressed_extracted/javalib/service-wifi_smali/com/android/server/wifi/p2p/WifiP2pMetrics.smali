.class public Lcom/android/server/wifi/p2p/WifiP2pMetrics;
.super Ljava/lang/Object;
.source "WifiP2pMetrics.java"


# instance fields
.field private mClock:Lcom/android/server/wifi/Clock;

.field private final mConnectionEventList:Ljava/util/List;

.field private final mContext:Landroid/content/Context;

.field private mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

.field private mCurrentConnectionEventStartTime:J

.field private mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

.field private mCurrentGroupEventIdleStartTime:J

.field private mCurrentGroupEventStartTime:J

.field private final mGroupEventList:Ljava/util/List;

.field private mIsCountryCodeWorldMode:Z

.field private mLastConnectionEventStartTime:J

.field private mLastConnectionEventUid:I

.field private mLastConnectionTryCount:I

.field private final mLock:Ljava/lang/Object;

.field private mNumPersistentGroup:I

.field private final mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V
    .registers 4

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mIsCountryCodeWorldMode:Z

    .line 70
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    .line 124
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 125
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mContext:Landroid/content/Context;

    const/4 p1, 0x0

    .line 126
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mNumPersistentGroup:I

    return-void
.end method

.method private convertBandStatsLog(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_10

    const/4 p0, 0x2

    if-eq p1, p0, :cond_10

    const/4 p0, 0x3

    if-eq p1, p0, :cond_10

    const/4 p0, 0x4

    if-eq p1, p0, :cond_10

    const/4 p0, 0x5

    if-eq p1, p0, :cond_10

    const/4 p0, 0x0

    :cond_10
    return p0
.end method

.method private convertConnectionType(I)I
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_10

    const/4 v0, 0x2

    if-eq p1, p0, :cond_f

    const/4 p0, 0x3

    if-eq p1, v0, :cond_e

    if-eq p1, p0, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x4

    :cond_e
    return p0

    :cond_f
    return v0

    :cond_10
    return p0
.end method

.method private convertFailureCode(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_1a

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0x9

    return p0

    :pswitch_8
    const/16 p0, 0x8

    return p0

    :pswitch_b
    const/4 p0, 0x7

    return p0

    :pswitch_d
    const/4 p0, 0x6

    return p0

    :pswitch_f
    const/4 p0, 0x5

    return p0

    :pswitch_11
    const/4 p0, 0x4

    return p0

    :pswitch_13
    const/4 p0, 0x3

    return p0

    :pswitch_15
    const/4 p0, 0x2

    return p0

    :pswitch_17
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method private convertGroupOwnerBand(I)I
    .registers 3

    .line 0
    const/16 p0, 0x96c

    if-lt p1, p0, :cond_6

    const/4 p0, 0x5

    return p0

    :cond_6
    const/4 p0, 0x1

    if-eqz p1, :cond_13

    const/4 v0, 0x2

    if-eq p1, p0, :cond_12

    if-eq p1, v0, :cond_10

    const/4 p0, 0x0

    return p0

    :cond_10
    const/4 p0, 0x3

    return p0

    :cond_12
    return v0

    :cond_13
    return p0
.end method

.method private convertGroupRole(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_8

    if-eq p1, p0, :cond_7

    const/4 p0, 0x0

    return p0

    :cond_7
    const/4 p0, 0x2

    :cond_8
    return p0
.end method

.method private getConnectivityLevelFailureCodeToString(I)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_22

    .line 337
    const-string p0, "UNKNOWN"

    return-object p0

    .line 334
    :pswitch_6
    const-string p0, "CREATE_GROUP_FAILED"

    return-object p0

    .line 332
    :pswitch_9
    const-string p0, "GROUP_REMOVED"

    return-object p0

    .line 330
    :pswitch_c
    const-string p0, "NEW_CONNECTION_ATTEMPT"

    return-object p0

    .line 328
    :pswitch_f
    const-string p0, "USER_REJECT"

    return-object p0

    .line 326
    :pswitch_12
    const-string p0, "INVITATION_FAIL"

    return-object p0

    .line 324
    :pswitch_15
    const-string p0, "PROV_DISC_FAIL"

    return-object p0

    .line 322
    :pswitch_18
    const-string p0, "CANCEL"

    return-object p0

    .line 320
    :pswitch_1b
    const-string p0, "TIMEOUT"

    return-object p0

    .line 318
    :pswitch_1e
    const-string p0, "NONE"

    return-object p0

    nop

    :pswitch_data_22
    .packed-switch 0x1
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private getGroupRoleToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_b

    const/4 p0, 0x1

    if-eq p1, p0, :cond_8

    .line 311
    const-string p0, "UNKNOWN DURING CONNECT"

    return-object p0

    .line 309
    :cond_8
    const-string p0, "CLIENT"

    return-object p0

    .line 307
    :cond_b
    const-string p0, "OWNER"

    return-object p0
.end method

.method private getWifiStaFrequency()I
    .registers 2

    .line 627
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mContext:Landroid/content/Context;

    const-class v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 628
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 629
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v0

    if-lez v0, :cond_19

    .line 630
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p0

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private getconnectionTypeToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_17

    const/4 p0, 0x1

    if-eq p1, p0, :cond_14

    const/4 p0, 0x2

    if-eq p1, p0, :cond_11

    const/4 p0, 0x3

    if-eq p1, p0, :cond_e

    .line 300
    const-string p0, "UNKNOWN"

    return-object p0

    .line 298
    :cond_e
    const-string p0, "FAST"

    return-object p0

    .line 296
    :cond_11
    const-string p0, "LOCAL"

    return-object p0

    .line 294
    :cond_14
    const-string p0, "REINVOKE"

    return-object p0

    .line 292
    :cond_17
    const-string p0, "FRESH"

    return-object p0
.end method


# virtual methods
.method public clear()V
    .registers 4

    .line 133
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 134
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 135
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-eqz v1, :cond_14

    .line 136
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_29

    .line 138
    :cond_14
    :goto_14
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 139
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-eqz v1, :cond_22

    .line 140
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    .line 143
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_12

    throw p0
.end method

.method public consolidateProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;
    .registers 7

    .line 150
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 151
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    iget v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mNumPersistentGroup:I

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numPersistentGroup:I

    .line 152
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 153
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-eqz v2, :cond_15

    add-int/lit8 v1, v1, -0x1

    .line 156
    :cond_15
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    new-array v3, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iput-object v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    const/4 v2, 0x0

    move v3, v2

    :goto_1d
    if-ge v3, v1, :cond_32

    .line 159
    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    iget-object v4, v4, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget-object v5, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :catchall_30
    move-exception p0

    goto :goto_59

    .line 162
    :cond_32
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 163
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-eqz v3, :cond_3e

    add-int/lit8 v1, v1, -0x1

    .line 166
    :cond_3e
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    new-array v4, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iput-object v4, v3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_30

    .line 171
    :goto_44
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    if-ge v2, v1, :cond_57

    .line 169
    :try_start_48
    iget-object v3, v3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget-object v4, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 171
    :cond_57
    monitor-exit v0

    return-object v3

    .line 172
    :goto_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_48 .. :try_end_5a} :catchall_30

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 16

    .line 181
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 182
    :try_start_3
    const-string v0, "WifiP2pMetrics:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 183
    const-string v0, "mConnectionEvents:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    if-eqz v2, :cond_119

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    .line 185
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 186
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 187
    iget-wide v8, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->startTimeMillis:J

    invoke-virtual {v7, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 188
    const-string v8, "startTime="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    iget-wide v8, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->startTimeMillis:J

    cmp-long v4, v8, v4

    if-nez v4, :cond_45

    .line 190
    const-string v4, "            <null>"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4c

    :catchall_41
    move-exception v0

    move-object p0, v0

    goto/16 :goto_208

    .line 192
    :cond_45
    invoke-static {v7}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    :goto_4c
    const-string v4, ", connectionType="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    .line 195
    invoke-direct {p0, v4}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getconnectionTypeToString(I)Ljava/lang/String;

    move-result-object v4

    .line 194
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    const-string v4, ", wpsMethod="

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    iget v4, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->wpsMethod:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_8c

    if-eqz v4, :cond_86

    if-eq v4, v3, :cond_80

    const/4 v3, 0x2

    if-eq v4, v3, :cond_7a

    const/4 v3, 0x3

    if-eq v4, v3, :cond_74

    .line 214
    const-string v3, "UNKNOWN"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_91

    .line 211
    :cond_74
    const-string v3, "LABLE"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_91

    .line 208
    :cond_7a
    const-string v3, "KEYPAD"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_91

    .line 205
    :cond_80
    const-string v3, "DISPLAY"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_91

    .line 202
    :cond_86
    const-string v3, "PBC"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_91

    .line 199
    :cond_8c
    const-string v3, "NA"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    :goto_91
    const-string v3, ", durationTakenToConnectMillis="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->durationTakenToConnectMillis:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 219
    const-string v3, ", groupRole="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getGroupRoleToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    const-string v3, ", tryCount="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->tryCount:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 222
    const-string v3, ", inviteToNeg="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    iget-boolean v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 224
    const-string v3, ", isCcWw="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    iget-boolean v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->isCountryCodeWorldMode:Z

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 226
    const-string v3, ", band="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 227
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->band:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 228
    const-string v3, ", freq="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->frequencyMhz:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 230
    const-string v3, ", sta freq="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->staFrequencyMhz:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 232
    const-string v3, ", uid="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 234
    const-string v3, ", attributionTag="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    iget-object v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    const-string v3, ", connectivityLevelFailureCode="

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    .line 237
    invoke-direct {p0, v3}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getConnectivityLevelFailureCodeToString(I)Ljava/lang/String;

    move-result-object v3

    .line 236
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    iget-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-ne v2, v3, :cond_110

    .line 240
    const-string v2, " CURRENTLY OPEN EVENT"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    :cond_110
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_13

    .line 244
    :cond_119
    const-string v0, "mGroupEvents:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 245
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_124
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    .line 246
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 248
    iget-wide v8, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->startTimeMillis:J

    invoke-virtual {v7, v8, v9}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 249
    const-string v8, "netId="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    iget v8, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 251
    const-string v8, ", startTime="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    iget-wide v8, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->startTimeMillis:J

    cmp-long v8, v8, v4

    if-nez v8, :cond_156

    const-string v7, "            <null>"

    goto :goto_165

    .line 253
    :cond_156
    const-string v13, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v8, v7

    move-object v9, v7

    move-object v10, v7

    move-object v11, v7

    move-object v12, v7

    filled-new-array/range {v7 .. v12}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v13, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 252
    :goto_165
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    const-string v7, ", channelFrequency="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    iget v7, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->channelFrequency:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 256
    const-string v7, ", groupRole="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    iget v7, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->groupRole:I

    if-eq v7, v3, :cond_181

    .line 263
    const-string v7, "GroupOwner"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_186

    .line 259
    :cond_181
    const-string v7, "GroupClient"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    :goto_186
    const-string v7, ", numConnectedClients="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    iget v7, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 268
    const-string v7, ", numCumulativeClients="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    iget v7, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numCumulativeClients:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    const-string v7, ", sessionDurationMillis="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    iget v7, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->sessionDurationMillis:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 272
    const-string v7, ", idleDurationMillis="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    iget v7, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 275
    iget-object v7, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-ne v2, v7, :cond_1b7

    .line 276
    const-string v2, " CURRENTLY OPEN EVENT"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    :cond_1b7
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_124

    .line 280
    :cond_1c0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mWifiP2pStatsProto.numPersistentGroup="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mNumPersistentGroup:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mWifiP2pStatsProto.numTotalPeerScans="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalPeerScans:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mWifiP2pStatsProto.numTotalServiceScans="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalServiceScans:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 286
    monitor-exit v1

    return-void

    :goto_208
    monitor-exit v1
    :try_end_209
    .catchall {:try_start_3 .. :try_end_209} :catchall_41

    throw p0
.end method

.method public endConnectionEvent(I)V
    .registers 24

    move-object/from16 v0, p0

    move/from16 v6, p1

    .line 467
    iget-object v7, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 468
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "End connection event"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 469
    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez v2, :cond_1b

    .line 470
    const-string v2, ", mCurrentConnectionEvent:null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_63

    :catchall_18
    move-exception v0

    goto/16 :goto_e7

    .line 472
    :cond_1b
    const-string v2, ", curConnectionType:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    .line 473
    invoke-direct {v0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getconnectionTypeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", curGroupRole:"

    .line 474
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    .line 475
    invoke-direct {v0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getGroupRoleToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", curUid:"

    .line 476
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    .line 477
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", attributionTag:"

    .line 478
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget-object v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", curConnectivityLevelFailureCode:"

    .line 479
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    .line 480
    invoke-direct {v0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getConnectivityLevelFailureCodeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    :goto_63
    const-string v2, ", endConnectivityLevelFailureCode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getConnectivityLevelFailureCodeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    const-string v2, "WifiP2pMetrics"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez v1, :cond_85

    const/16 v4, 0x3e8

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 490
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->startConnectionEvent(ILandroid/net/wifi/p2p/WifiP2pConfig;IILjava/lang/String;)V

    .line 494
    :cond_85
    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget-object v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 495
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEventStartTime:J

    sub-long/2addr v2, v4

    long-to-int v2, v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->durationTakenToConnectMillis:I

    .line 497
    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iput v6, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    .line 498
    iget-boolean v2, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mIsCountryCodeWorldMode:Z

    iput-boolean v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->isCountryCodeWorldMode:Z

    .line 500
    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    .line 501
    invoke-direct {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->convertConnectionType(I)I

    move-result v9

    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v10, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->durationTakenToConnectMillis:I

    div-int/lit16 v11, v10, 0xc8

    .line 504
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->convertFailureCode(I)I

    move-result v12

    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    .line 505
    invoke-direct {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->convertGroupRole(I)I

    move-result v13

    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->band:I

    .line 506
    invoke-direct {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->convertBandStatsLog(I)I

    move-result v14

    iget-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v15, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->frequencyMhz:I

    iget v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->staFrequencyMhz:I

    iget v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    iget-boolean v4, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mIsCountryCodeWorldMode:Z

    iget-boolean v5, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

    iget v8, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->tryCount:I

    iget-object v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    move/from16 v20, v8

    const/16 v8, 0x1ac

    move-object/from16 v21, v1

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v4

    move/from16 v19, v5

    .line 500
    invoke-static/range {v8 .. v21}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIIIIIIIIZZILjava/lang/String;)V

    const/4 v1, 0x0

    .line 514
    iput-object v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    const/4 v1, 0x1

    if-ne v1, v6, :cond_e5

    const/4 v1, 0x0

    .line 516
    iput v1, v0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionTryCount:I

    .line 518
    :cond_e5
    monitor-exit v7

    return-void

    :goto_e7
    monitor-exit v7
    :try_end_e8
    .catchall {:try_start_7 .. :try_end_e8} :catchall_18

    throw v0
.end method

.method public endGroupEvent()V
    .registers 12

    .line 723
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 724
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-eqz v1, :cond_32

    .line 725
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 726
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventStartTime:J

    sub-long/2addr v2, v4

    long-to-int v2, v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->sessionDurationMillis:I

    .line 728
    iget-wide v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_39

    .line 729
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    int-to-long v5, v2

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 730
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    sub-long/2addr v7, v9

    add-long/2addr v5, v7

    long-to-int v2, v5

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    .line 732
    iput-wide v3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    goto :goto_39

    :catchall_30
    move-exception p0

    goto :goto_3e

    .line 735
    :cond_32
    const-string v1, "WifiP2pMetrics"

    const-string v2, "No current group!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_39
    :goto_39
    const/4 v1, 0x0

    .line 737
    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    .line 738
    monitor-exit v0

    return-void

    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_30

    throw p0
.end method

.method public getP2pGroupRoleString()Ljava/lang/String;
    .registers 1

    .line 373
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez p0, :cond_7

    .line 374
    const-string p0, "UNKNOWN"

    return-object p0

    .line 376
    :cond_7
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    if-nez p0, :cond_e

    const-string p0, "GO"

    return-object p0

    :cond_e
    const-string p0, "GC"

    return-object p0
.end method

.method public hasOngoingConnection()Z
    .registers 1

    .line 456
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public incrementPeerScans()V
    .registers 3

    .line 343
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 344
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalPeerScans:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalPeerScans:I

    .line 345
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public incrementServiceScans()V
    .registers 3

    .line 350
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 351
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mWifiP2pStatsProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalServiceScans:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalServiceScans:I

    .line 352
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public isP2pFastConnectionType()Z
    .registers 3

    .line 365
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return v0

    :cond_6
    const/4 v1, 0x3

    .line 368
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    if-ne v1, p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    return v0
.end method

.method public setFallbackToNegotiationOnInviteStatusInfoUnavailable()V
    .registers 2

    .line 526
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez p0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 529
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

    return-void
.end method

.method public setIsCountryCodeWorldMode(Z)V
    .registers 2

    .line 534
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mIsCountryCodeWorldMode:Z

    return-void
.end method

.method public startConnectionEvent(ILandroid/net/wifi/p2p/WifiP2pConfig;IILjava/lang/String;)V
    .registers 13

    .line 392
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p5, :cond_b

    .line 394
    :try_start_5
    const-string p5, ""

    goto :goto_b

    :catchall_8
    move-exception p0

    goto/16 :goto_11f

    .line 396
    :cond_b
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Start connection event"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 397
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez v2, :cond_1c

    .line 398
    const-string v2, ", mCurrentConnectionEvent:null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_64

    .line 400
    :cond_1c
    const-string v2, ", curConnectionType:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    .line 401
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getconnectionTypeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", curGroupRole:"

    .line 402
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    .line 403
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getGroupRoleToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", curUid:"

    .line 404
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", attributionTag:"

    .line 405
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget-object v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", curConnectivityLevelFailureCode:"

    .line 406
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    .line 407
    invoke-direct {p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getConnectivityLevelFailureCodeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 410
    :goto_64
    const-string v2, ", startConnectionType:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 411
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getconnectionTypeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", startGroupRole:"

    .line 412
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p3}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getGroupRoleToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", startUid:"

    .line 413
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", startAttributionTag:"

    .line 414
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 415
    const-string v2, "WifiP2pMetrics"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-eqz v1, :cond_9d

    const/4 v1, 0x7

    .line 418
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->endConnectionEvent(I)V

    .line 421
    :cond_9d
    :goto_9d
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x100

    const/4 v3, 0x0

    if-lt v1, v2, :cond_ae

    .line 422
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_9d

    .line 424
    :cond_ae
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEventStartTime:J

    .line 426
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    .line 427
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->startTimeMillis:J

    .line 428
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iput p1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    .line 429
    iput p3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    if-eqz p2, :cond_e8

    .line 432
    iget-object p1, p2, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    iget p1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    iput p1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->wpsMethod:I

    .line 433
    iget p1, p2, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->convertGroupOwnerBand(I)I

    move-result p1

    iput p1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->band:I

    .line 434
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    .line 435
    iget p3, p2, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    const/16 v1, 0x96c

    if-ge p3, v1, :cond_e4

    goto :goto_e6

    :cond_e4
    iget v3, p2, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    :goto_e6
    iput v3, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->frequencyMhz:I

    .line 437
    :cond_e8
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->getWifiStaFrequency()I

    move-result p2

    iput p2, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->staFrequencyMhz:I

    .line 438
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    iput p4, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    .line 439
    iput-object p5, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    .line 440
    iget p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionEventUid:I

    const/4 p3, 0x1

    if-ne p2, p4, :cond_10c

    iget-wide v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEventStartTime:J

    iget-wide v3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionEventStartTime:J

    const-wide/16 v5, 0x7530

    add-long/2addr v3, v5

    cmp-long p2, v1, v3

    if-gez p2, :cond_10c

    .line 442
    iget p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionTryCount:I

    add-int/2addr p2, p3

    iput p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionTryCount:I

    goto :goto_10e

    .line 444
    :cond_10c
    iput p3, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionTryCount:I

    .line 446
    :goto_10e
    iput p4, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionEventUid:I

    .line 447
    iget-wide p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentConnectionEventStartTime:J

    iput-wide p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionEventStartTime:J

    .line 448
    iget p2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLastConnectionTryCount:I

    iput p2, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->tryCount:I

    .line 450
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mConnectionEventList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    monitor-exit v0

    return-void

    :goto_11f
    monitor-exit v0
    :try_end_120
    .catchall {:try_start_5 .. :try_end_120} :catchall_8

    throw p0
.end method

.method public startGroupEvent(Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 646
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_6
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-eqz v1, :cond_10

    .line 650
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->endGroupEvent()V

    goto :goto_10

    :catchall_e
    move-exception p0

    goto :goto_7e

    .line 653
    :cond_10
    :goto_10
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x100

    if-lt v1, v2, :cond_21

    .line 654
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_10

    .line 656
    :cond_21
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventStartTime:J

    .line 657
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    if-nez v1, :cond_3c

    .line 658
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    goto :goto_40

    :cond_3c
    const-wide/16 v1, 0x0

    .line 660
    iput-wide v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    .line 663
    :goto_40
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    .line 664
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getNetworkId()I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    .line 665
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->startTimeMillis:J

    .line 666
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    .line 667
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getFrequency()I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->channelFrequency:I

    .line 668
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->isGroupOwner()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 670
    iput p1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->groupRole:I

    .line 671
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mGroupEventList:Ljava/util/List;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 672
    monitor-exit v0

    return-void

    :goto_7e
    monitor-exit v0
    :try_end_7f
    .catchall {:try_start_6 .. :try_end_7f} :catchall_e

    throw p0
.end method

.method public updateGroupEvent(Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 12

    .line 679
    const-string v0, "Updating group id "

    if-nez p1, :cond_5

    return-void

    .line 683
    :cond_5
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 684
    :try_start_8
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-nez v2, :cond_18

    .line 685
    const-string p0, "WifiP2pMetrics"

    const-string p1, "Cannot update group event due to no current group."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    monitor-exit v1

    return-void

    :catchall_15
    move-exception p0

    goto/16 :goto_a3

    .line 689
    :cond_18
    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getNetworkId()I

    move-result v3

    if-eq v2, v3, :cond_48

    .line 690
    const-string v2, "WifiP2pMetrics"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getNetworkId()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is different from current group id "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    monitor-exit v1

    return-void

    .line 696
    :cond_48
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    sub-int/2addr v0, v3

    .line 697
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    if-lez v0, :cond_68

    .line 699
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numCumulativeClients:I

    add-int/2addr v3, v0

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numCumulativeClients:I

    .line 704
    :cond_68
    iget-wide v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_8f

    .line 705
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-lez p1, :cond_a1

    .line 706
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    iget v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    int-to-long v2, v0

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 707
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    sub-long/2addr v6, v8

    add-long/2addr v2, v6

    long-to-int v0, v2

    iput v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    .line 709
    iput-wide v4, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    goto :goto_a1

    .line 712
    :cond_8f
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-nez p1, :cond_a1

    .line 713
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mCurrentGroupEventIdleStartTime:J

    .line 716
    :cond_a1
    :goto_a1
    monitor-exit v1

    return-void

    :goto_a3
    monitor-exit v1
    :try_end_a4
    .catchall {:try_start_8 .. :try_end_a4} :catchall_15

    throw p0
.end method

.method public updatePersistentGroup(Landroid/net/wifi/p2p/WifiP2pGroupList;)V
    .registers 3

    .line 357
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 358
    :try_start_3
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroupList;->getGroupList()Ljava/util/List;

    move-result-object p1

    .line 359
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->mNumPersistentGroup:I

    .line 360
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method
