.class public final Landroid/os/MotoBatteryStats;
.super Ljava/lang/Object;
.source "MotoBatteryStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/MotoBatteryStats$UidData;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/os/MotoBatteryStats;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist STATS_TYPE:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String;

.field public static final blacklist WAKE_TYPES:[I


# instance fields
.field private blacklist mAwakeTimeBattery:J

.field private blacklist mAwakeTimePlugged:J

.field private blacklist mBatteryCurtime:J

.field private blacklist mBatteryRealtime:J

.field private blacklist mBatteryUptime:J

.field private final blacklist mDataConnectionCount:[J

.field private final blacklist mDataConnectionTime:[J

.field private blacklist mDischargeAmountScreenOff:I

.field private blacklist mDischargeAmountScreenOn:I

.field private blacklist mGlobalWifiRunningTime:J

.field private blacklist mHighDischargeAmountSinceCharge:I

.field private blacklist mIdleModeCount:I

.field private blacklist mIdleModeTime:J

.field private blacklist mInteractiveTime:J

.field private blacklist mLowDischargeAmountSinceCharge:I

.field private blacklist mMobileTcpBytesReceived:J

.field private blacklist mMobileTcpBytesSent:J

.field private blacklist mPhoneOnTime:J

.field private blacklist mRadioDataUptime:J

.field private blacklist mRadioDataUptimeCount:I

.field private final blacklist mScreenBrightnessTime:[J

.field private blacklist mScreenOnTime:J

.field private blacklist mSignalScanningTime:J

.field private final blacklist mSignalStrengthCount:[J

.field private final blacklist mSignalStrengthTime:[J

.field private blacklist mTotalTcpBytesReceived:J

.field private blacklist mTotalTcpBytesSent:J

.field private blacklist mUidData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/os/MotoBatteryStats$UidData;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mUnPlugTime:J

.field private blacklist mWifiOnTime:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 37
    const-class v0, Landroid/os/MotoBatteryStats;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/os/MotoBatteryStats;->TAG:Ljava/lang/String;

    .line 38
    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/os/MotoBatteryStats;->WAKE_TYPES:[I

    .line 189
    new-instance v0, Landroid/os/MotoBatteryStats$1;

    invoke-direct {v0}, Landroid/os/MotoBatteryStats$1;-><init>()V

    sput-object v0, Landroid/os/MotoBatteryStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/BatteryStats;)V
    .registers 31
    .param p1, "battStats"    # Landroid/os/BatteryStats;

    .line 75
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v2, 0x5

    new-array v3, v2, [J

    iput-object v3, v0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    .line 67
    new-array v3, v2, [J

    iput-object v3, v0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    .line 68
    new-array v3, v2, [J

    iput-object v3, v0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    .line 69
    sget v3, Landroid/os/BatteryStats;->NUM_DATA_CONNECTION_TYPES:I

    new-array v3, v3, [J

    iput-object v3, v0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    .line 70
    sget v3, Landroid/os/BatteryStats;->NUM_DATA_CONNECTION_TYPES:I

    new-array v3, v3, [J

    iput-object v3, v0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    .line 72
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    .line 76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    .line 77
    .local v3, "rawRealtime":J
    const/4 v7, 0x2

    invoke-virtual {v1, v3, v4, v7}, Landroid/os/BatteryStats;->computeBatteryRealtime(JI)J

    move-result-wide v8

    .line 78
    .local v8, "batteryRealtime":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    mul-long/2addr v10, v5

    .line 79
    .local v10, "rawUptime":J
    invoke-virtual {v1, v10, v11, v7}, Landroid/os/BatteryStats;->computeBatteryUptime(JI)J

    move-result-wide v5

    .line 80
    .local v5, "batteryUptime":J
    iput-wide v8, v0, Landroid/os/MotoBatteryStats;->mBatteryCurtime:J

    .line 81
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->computeRealtime(JI)J

    move-result-wide v12

    sub-long v12, v8, v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mUnPlugTime:J

    .line 82
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getMobileRadioActiveTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mRadioDataUptime:J

    .line 83
    invoke-virtual {v1, v7}, Landroid/os/BatteryStats;->getMobileRadioActiveCount(I)I

    move-result v12

    iput v12, v0, Landroid/os/MotoBatteryStats;->mRadioDataUptimeCount:I

    .line 84
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getScreenOnTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mScreenOnTime:J

    .line 85
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getInteractiveTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mInteractiveTime:J

    .line 86
    invoke-virtual {v1, v7, v8, v9, v7}, Landroid/os/BatteryStats;->getDeviceIdleModeTime(IJI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mIdleModeTime:J

    .line 88
    invoke-virtual {v1, v7, v7}, Landroid/os/BatteryStats;->getDeviceIdleModeCount(II)I

    move-result v12

    iput v12, v0, Landroid/os/MotoBatteryStats;->mIdleModeCount:I

    .line 91
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_6b
    if-ge v12, v2, :cond_78

    .line 92
    iget-object v13, v0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    invoke-virtual {v1, v12, v8, v9, v7}, Landroid/os/BatteryStats;->getScreenBrightnessTime(IJI)J

    move-result-wide v14

    aput-wide v14, v13, v12

    .line 91
    add-int/lit8 v12, v12, 0x1

    goto :goto_6b

    .line 96
    .end local v12    # "i":I
    :cond_78
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getPhoneOnTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mPhoneOnTime:J

    .line 98
    const/4 v12, 0x0

    .restart local v12    # "i":I
    :goto_7f
    if-ge v12, v2, :cond_95

    .line 99
    iget-object v13, v0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    invoke-virtual {v1, v12, v8, v9, v7}, Landroid/os/BatteryStats;->getPhoneSignalStrengthTime(IJI)J

    move-result-wide v14

    aput-wide v14, v13, v12

    .line 101
    iget-object v13, v0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    invoke-virtual {v1, v12, v7}, Landroid/os/BatteryStats;->getPhoneSignalStrengthCount(II)I

    move-result v14

    int-to-long v14, v14

    aput-wide v14, v13, v12

    .line 98
    add-int/lit8 v12, v12, 0x1

    goto :goto_7f

    .line 105
    .end local v12    # "i":I
    :cond_95
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getPhoneSignalScanningTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mSignalScanningTime:J

    .line 107
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9c
    sget v12, Landroid/os/BatteryStats;->NUM_DATA_CONNECTION_TYPES:I

    if-ge v2, v12, :cond_b4

    .line 108
    iget-object v12, v0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    invoke-virtual {v1, v2, v8, v9, v7}, Landroid/os/BatteryStats;->getPhoneDataConnectionTime(IJI)J

    move-result-wide v13

    aput-wide v13, v12, v2

    .line 110
    iget-object v12, v0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    invoke-virtual {v1, v2, v7}, Landroid/os/BatteryStats;->getPhoneDataConnectionCount(II)I

    move-result v13

    int-to-long v13, v13

    aput-wide v13, v12, v2

    .line 107
    add-int/lit8 v2, v2, 0x1

    goto :goto_9c

    .line 114
    .end local v2    # "i":I
    :cond_b4
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getWifiOnTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mWifiOnTime:J

    .line 115
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->getGlobalWifiRunningTime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mGlobalWifiRunningTime:J

    .line 116
    invoke-virtual {v1, v5, v6, v7}, Landroid/os/BatteryStats;->computeBatteryUptime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mBatteryUptime:J

    .line 117
    invoke-virtual {v1, v8, v9, v7}, Landroid/os/BatteryStats;->computeBatteryRealtime(JI)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mBatteryRealtime:J

    .line 119
    const/4 v2, 0x1

    invoke-virtual {v1, v2, v7}, Landroid/os/BatteryStats;->getNetworkActivityBytes(II)J

    move-result-wide v12

    iput-wide v12, v0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesSent:J

    .line 121
    const/4 v12, 0x0

    invoke-virtual {v1, v12, v7}, Landroid/os/BatteryStats;->getNetworkActivityBytes(II)J

    move-result-wide v13

    iput-wide v13, v0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesReceived:J

    .line 123
    invoke-virtual {v1, v2, v7}, Landroid/os/BatteryStats;->getNetworkActivityBytes(II)J

    move-result-wide v13

    .line 125
    .local v13, "mobileTx":J
    const/4 v2, 0x3

    invoke-virtual {v1, v2, v7}, Landroid/os/BatteryStats;->getNetworkActivityBytes(II)J

    move-result-wide v15

    .line 127
    .local v15, "wifiTx":J
    move-wide/from16 v17, v8

    .end local v8    # "batteryRealtime":J
    .local v17, "batteryRealtime":J
    add-long v7, v13, v15

    iput-wide v7, v0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesSent:J

    .line 128
    const/4 v2, 0x2

    invoke-virtual {v1, v12, v2}, Landroid/os/BatteryStats;->getNetworkActivityBytes(II)J

    move-result-wide v7

    .line 130
    .local v7, "mobileRx":J
    invoke-virtual {v1, v2, v2}, Landroid/os/BatteryStats;->getNetworkActivityBytes(II)J

    move-result-wide v19

    .line 132
    .local v19, "wifiRx":J
    add-long v1, v7, v19

    iput-wide v1, v0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesReceived:J

    .line 133
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats;->getLowDischargeAmountSinceCharge()I

    move-result v1

    iput v1, v0, Landroid/os/MotoBatteryStats;->mLowDischargeAmountSinceCharge:I

    .line 134
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats;->getHighDischargeAmountSinceCharge()I

    move-result v1

    iput v1, v0, Landroid/os/MotoBatteryStats;->mHighDischargeAmountSinceCharge:I

    .line 135
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats;->getDischargeAmountScreenOn()I

    move-result v1

    iput v1, v0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOn:I

    .line 136
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats;->getDischargeAmountScreenOff()I

    move-result v1

    iput v1, v0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOff:I

    .line 138
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats;->getUidStats()Landroid/util/SparseArray;

    move-result-object v1

    .line 139
    .local v1, "uidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid;>;"
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 140
    .local v2, "count":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_117
    if-ge v9, v2, :cond_16c

    .line 141
    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v12

    .line 142
    .local v12, "uid":I
    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v22, v1

    .end local v1    # "uidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid;>;"
    .local v22, "uidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid;>;"
    move-object/from16 v1, v21

    check-cast v1, Landroid/os/BatteryStats$Uid;

    .line 143
    .local v1, "uidInfo":Landroid/os/BatteryStats$Uid;
    move-wide/from16 v23, v3

    move-wide/from16 v27, v17

    move/from16 v17, v2

    move-wide/from16 v2, v27

    .end local v3    # "rawRealtime":J
    .local v2, "batteryRealtime":J
    .local v17, "count":I
    .local v23, "rawRealtime":J
    invoke-direct {v0, v1, v2, v3}, Landroid/os/MotoBatteryStats;->create(Landroid/os/BatteryStats$Uid;J)Landroid/os/MotoBatteryStats$UidData;

    move-result-object v4

    .line 144
    .local v4, "data":Landroid/os/MotoBatteryStats$UidData;
    if-eqz v4, :cond_143

    .line 145
    move-object/from16 v18, v1

    .end local v1    # "uidInfo":Landroid/os/BatteryStats$Uid;
    .local v18, "uidInfo":Landroid/os/BatteryStats$Uid;
    iget-object v1, v0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-wide/from16 v25, v2

    goto :goto_15f

    .line 147
    .end local v18    # "uidInfo":Landroid/os/BatteryStats$Uid;
    .restart local v1    # "uidInfo":Landroid/os/BatteryStats$Uid;
    :cond_143
    move-object/from16 v18, v1

    .end local v1    # "uidInfo":Landroid/os/BatteryStats$Uid;
    .restart local v18    # "uidInfo":Landroid/os/BatteryStats$Uid;
    sget-object v0, Landroid/os/MotoBatteryStats;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v25, v2

    .end local v2    # "batteryRealtime":J
    .local v25, "batteryRealtime":J
    const-string v2, "Uid data is null for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    .end local v4    # "data":Landroid/os/MotoBatteryStats$UidData;
    .end local v12    # "uid":I
    .end local v18    # "uidInfo":Landroid/os/BatteryStats$Uid;
    :goto_15f
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v17

    move-object/from16 v1, v22

    move-wide/from16 v3, v23

    move-wide/from16 v17, v25

    goto :goto_117

    .line 150
    .end local v9    # "i":I
    .end local v22    # "uidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid;>;"
    .end local v23    # "rawRealtime":J
    .end local v25    # "batteryRealtime":J
    .local v1, "uidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid;>;"
    .local v2, "count":I
    .restart local v3    # "rawRealtime":J
    .local v17, "batteryRealtime":J
    :cond_16c
    return-void
.end method

.method protected constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v0, 0x5

    new-array v1, v0, [J

    iput-object v1, p0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    .line 67
    new-array v1, v0, [J

    iput-object v1, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    .line 68
    new-array v0, v0, [J

    iput-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    .line 69
    sget v0, Landroid/os/BatteryStats;->NUM_DATA_CONNECTION_TYPES:I

    new-array v0, v0, [J

    iput-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    .line 70
    sget v0, Landroid/os/BatteryStats;->NUM_DATA_CONNECTION_TYPES:I

    new-array v0, v0, [J

    iput-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryCurtime:J

    .line 154
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mUnPlugTime:J

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptime:J

    .line 156
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptimeCount:I

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mScreenOnTime:J

    .line 158
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mInteractiveTime:J

    .line 159
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mIdleModeTime:J

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/MotoBatteryStats;->mIdleModeCount:I

    .line 161
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mPhoneOnTime:J

    .line 162
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mSignalScanningTime:J

    .line 163
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mWifiOnTime:J

    .line 164
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mGlobalWifiRunningTime:J

    .line 165
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mAwakeTimeBattery:J

    .line 166
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mAwakeTimePlugged:J

    .line 167
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryUptime:J

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryRealtime:J

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesSent:J

    .line 170
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesReceived:J

    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesSent:J

    .line 172
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesReceived:J

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/MotoBatteryStats;->mLowDischargeAmountSinceCharge:I

    .line 174
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/MotoBatteryStats;->mHighDischargeAmountSinceCharge:I

    .line 175
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOn:I

    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOff:I

    .line 178
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readLongArray([J)V

    .line 179
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readLongArray([J)V

    .line 180
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readLongArray([J)V

    .line 181
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readLongArray([J)V

    .line 182
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readLongArray([J)V

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 184
    .local v0, "hasUidData":Z
    if-eqz v0, :cond_da

    .line 185
    invoke-virtual {p1}, Landroid/os/Parcel;->readSerializable()Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    iput-object v1, p0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    .line 187
    :cond_da
    return-void
.end method

.method private static blacklist convertMsToUs(J)J
    .registers 4
    .param p0, "timeMs"    # J

    .line 589
    const-wide/16 v0, 0x3e8

    mul-long/2addr v0, p0

    return-wide v0
.end method

.method private static blacklist convertUsToMs(J)J
    .registers 4
    .param p0, "timeUs"    # J

    .line 585
    const-wide/16 v0, 0x3e8

    div-long v0, p0, v0

    return-wide v0
.end method

.method private blacklist create(Landroid/os/BatteryStats$Uid;J)Landroid/os/MotoBatteryStats$UidData;
    .registers 34
    .param p1, "uidInfo"    # Landroid/os/BatteryStats$Uid;
    .param p2, "batteryRealtime"    # J

    .line 420
    move-object/from16 v0, p1

    move-wide/from16 v1, p2

    const/4 v3, 0x0

    .line 421
    .local v3, "uidData":Landroid/os/MotoBatteryStats$UidData;
    if-nez v0, :cond_9

    .line 422
    const/4 v4, 0x0

    return-object v4

    .line 424
    :cond_9
    new-instance v4, Landroid/os/MotoBatteryStats$UidData;

    sget v5, Landroid/os/BatteryStats$Uid;->NUM_USER_ACTIVITY_TYPES:I

    sget-object v6, Landroid/os/MotoBatteryStats;->WAKE_TYPES:[I

    array-length v6, v6

    invoke-direct {v4, v5, v6}, Landroid/os/MotoBatteryStats$UidData;-><init>(II)V

    move-object v3, v4

    .line 426
    const/4 v4, 0x2

    invoke-virtual {v0, v1, v2, v4}, Landroid/os/BatteryStats$Uid;->getFullWifiLockTime(JI)J

    move-result-wide v5

    iput-wide v5, v3, Landroid/os/MotoBatteryStats$UidData;->mFullWifiLockTime:J

    .line 427
    invoke-virtual {v0, v4}, Landroid/os/BatteryStats$Uid;->getMobileRadioActiveTime(I)J

    move-result-wide v5

    iput-wide v5, v3, Landroid/os/MotoBatteryStats$UidData;->mMobileRadioActiveTime:J

    .line 428
    invoke-virtual {v0, v4}, Landroid/os/BatteryStats$Uid;->getMobileRadioActiveCount(I)I

    move-result v5

    iput v5, v3, Landroid/os/MotoBatteryStats$UidData;->mMobileRadioActiveCount:I

    .line 429
    invoke-static {v0, v4}, Landroid/os/MotoBatteryStats;->getScreenUsageTimeMs(Landroid/os/BatteryStats$Uid;I)J

    move-result-wide v5

    iput-wide v5, v3, Landroid/os/MotoBatteryStats$UidData;->mScreenUsageTime:J

    .line 430
    invoke-static {v0, v4}, Landroid/os/MotoBatteryStats;->getProcessForegroundTimeMs(Landroid/os/BatteryStats$Uid;I)J

    move-result-wide v5

    iput-wide v5, v3, Landroid/os/MotoBatteryStats$UidData;->mForegroundServiceTime:J

    .line 431
    invoke-static {v0, v4}, Landroid/os/MotoBatteryStats;->getProcessBackgroundTimeMs(Landroid/os/BatteryStats$Uid;I)J

    move-result-wide v5

    iput-wide v5, v3, Landroid/os/MotoBatteryStats$UidData;->mProcessBackgroundTime:J

    .line 432
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats$Uid;->getPidStats()Landroid/util/SparseArray;

    move-result-object v5

    .line 433
    .local v5, "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    if-eqz v5, :cond_56

    .line 434
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    .line 435
    .local v6, "N":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_44
    if-ge v7, v6, :cond_56

    .line 436
    invoke-virtual {v5, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/os/BatteryStats$Uid$Pid;

    .line 437
    .local v8, "pidData":Landroid/os/BatteryStats$Uid$Pid;
    iget-wide v9, v3, Landroid/os/MotoBatteryStats$UidData;->mWakeSum:J

    iget-wide v11, v8, Landroid/os/BatteryStats$Uid$Pid;->mWakeSumMs:J

    add-long/2addr v9, v11

    iput-wide v9, v3, Landroid/os/MotoBatteryStats$UidData;->mWakeSum:J

    .line 435
    .end local v8    # "pidData":Landroid/os/BatteryStats$Uid$Pid;
    add-int/lit8 v7, v7, 0x1

    goto :goto_44

    .line 440
    .end local v6    # "N":I
    .end local v7    # "i":I
    :cond_56
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats$Uid;->getProcessStats()Landroid/util/ArrayMap;

    move-result-object v6

    .line 441
    .local v6, "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    const/4 v7, 0x1

    if-eqz v6, :cond_fa

    .line 443
    const/4 v8, 0x0

    .line 444
    .local v8, "numCpuSteps":I
    new-array v9, v8, [J

    .line 445
    .local v9, "cpuSteps":[J
    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_68
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/BatteryStats$Uid$Proc;

    .line 446
    .local v11, "stats":Landroid/os/BatteryStats$Uid$Proc;
    invoke-virtual {v11}, Landroid/os/BatteryStats$Uid$Proc;->countExcessivePowers()I

    move-result v12

    .line 447
    .local v12, "N":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_79
    if-ge v13, v12, :cond_c6

    .line 448
    invoke-virtual {v11, v13}, Landroid/os/BatteryStats$Uid$Proc;->getExcessivePower(I)Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;

    move-result-object v14

    .line 452
    .local v14, "power":Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;
    iget v15, v14, Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;->type:I

    sub-int/2addr v15, v7

    .line 453
    .local v15, "index":I
    if-ltz v15, :cond_a1

    iget-object v7, v3, Landroid/os/MotoBatteryStats$UidData;->mExcessivePowerOverTime:[J

    array-length v7, v7

    if-ge v15, v7, :cond_a1

    .line 454
    iget-object v7, v3, Landroid/os/MotoBatteryStats$UidData;->mExcessivePowerUsedTime:[J

    aget-wide v17, v7, v15

    move-object/from16 v19, v5

    .end local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .local v19, "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    iget-wide v4, v14, Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;->usedTime:J

    add-long v17, v17, v4

    aput-wide v17, v7, v15

    .line 455
    iget-object v4, v3, Landroid/os/MotoBatteryStats$UidData;->mExcessivePowerOverTime:[J

    aget-wide v17, v4, v15

    move-object v7, v6

    .end local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .local v7, "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    iget-wide v5, v14, Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;->overTime:J

    add-long v17, v17, v5

    aput-wide v17, v4, v15

    goto :goto_be

    .line 453
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_a1
    move-object/from16 v19, v5

    move-object v7, v6

    .line 457
    .end local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .end local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    sget-object v4, Landroid/os/MotoBatteryStats;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unsupported excessive type "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v14, Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;->type:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    .end local v14    # "power":Landroid/os/BatteryStats$Uid$Proc$ExcessivePower;
    .end local v15    # "index":I
    :goto_be
    add-int/lit8 v13, v13, 0x1

    move-object v6, v7

    move-object/from16 v5, v19

    const/4 v4, 0x2

    const/4 v7, 0x1

    goto :goto_79

    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_c6
    move-object/from16 v19, v5

    move-object v7, v6

    .line 461
    .end local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .end local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v13    # "i":I
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    iget-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mForegroundTime:J

    const/4 v6, 0x2

    invoke-virtual {v11, v6}, Landroid/os/BatteryStats$Uid$Proc;->getForegroundTime(I)J

    move-result-wide v13

    add-long/2addr v4, v13

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mForegroundTime:J

    .line 462
    iget v4, v3, Landroid/os/MotoBatteryStats$UidData;->mStarts:I

    invoke-virtual {v11, v6}, Landroid/os/BatteryStats$Uid$Proc;->getStarts(I)I

    move-result v5

    add-int/2addr v4, v5

    iput v4, v3, Landroid/os/MotoBatteryStats$UidData;->mStarts:I

    .line 463
    iget-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mSystemTime:J

    invoke-virtual {v11, v6}, Landroid/os/BatteryStats$Uid$Proc;->getSystemTime(I)J

    move-result-wide v13

    add-long/2addr v4, v13

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mSystemTime:J

    .line 464
    iget-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mUserTime:J

    invoke-virtual {v11, v6}, Landroid/os/BatteryStats$Uid$Proc;->getUserTime(I)J

    move-result-wide v13

    add-long/2addr v4, v13

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mUserTime:J

    .line 465
    .end local v11    # "stats":Landroid/os/BatteryStats$Uid$Proc;
    .end local v12    # "N":I
    move v4, v6

    move-object v6, v7

    move-object/from16 v5, v19

    const/4 v7, 0x1

    goto/16 :goto_68

    .line 445
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_f5
    move-object/from16 v19, v5

    move-object v7, v6

    move v6, v4

    .end local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .end local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    goto :goto_fe

    .line 441
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v8    # "numCpuSteps":I
    .end local v9    # "cpuSteps":[J
    .end local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .restart local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_fa
    move-object/from16 v19, v5

    move-object v7, v6

    move v6, v4

    .line 468
    .end local v5    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    .end local v6    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v19    # "pidStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Pid;>;"
    :goto_fe
    invoke-virtual {v0, v1, v2, v6}, Landroid/os/BatteryStats$Uid;->getWifiScanTime(JI)J

    move-result-wide v4

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mScanWifiLockTime:J

    .line 470
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats$Uid;->getSensorStats()Landroid/util/SparseArray;

    move-result-object v4

    .line 471
    .local v4, "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    if-eqz v4, :cond_15e

    .line 472
    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v6

    .line 473
    .local v6, "NSE":I
    const/4 v8, 0x0

    .local v8, "ise":I
    :goto_10f
    if-ge v8, v6, :cond_158

    .line 474
    invoke-virtual {v4, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/BatteryStats$Uid$Sensor;

    .line 475
    .local v9, "se":Landroid/os/BatteryStats$Uid$Sensor;
    invoke-virtual {v4, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v10

    .line 476
    .local v10, "sensorNumber":I
    invoke-virtual {v9}, Landroid/os/BatteryStats$Uid$Sensor;->getHandle()I

    move-result v11

    .line 477
    .local v11, "sensorType":I
    invoke-virtual {v9}, Landroid/os/BatteryStats$Uid$Sensor;->getSensorTime()Landroid/os/BatteryStats$Timer;

    move-result-object v12

    .line 478
    .local v12, "timer":Landroid/os/BatteryStats$Timer;
    if-eqz v12, :cond_14b

    .line 480
    const/4 v13, 0x2

    invoke-virtual {v12, v1, v2, v13}, Landroid/os/BatteryStats$Timer;->getTotalTimeLocked(JI)J

    move-result-wide v14

    const-wide/16 v17, 0x3e8

    div-long v14, v14, v17

    .line 481
    .local v14, "time":J
    invoke-virtual {v12, v13}, Landroid/os/BatteryStats$Timer;->getCountLocked(I)I

    move-result v5

    .line 482
    .local v5, "count":I
    move-object/from16 v18, v4

    .end local v4    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .local v18, "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    new-array v4, v13, [J

    .line 483
    .local v4, "data":[J
    const/4 v13, 0x0

    aput-wide v14, v4, v13

    .line 484
    move/from16 v20, v6

    move-object v13, v7

    .end local v6    # "NSE":I
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .local v13, "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .local v20, "NSE":I
    int-to-long v6, v5

    const/16 v16, 0x1

    aput-wide v6, v4, v16

    .line 485
    iget-object v6, v3, Landroid/os/MotoBatteryStats$UidData;->mSensorStats:Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_150

    .line 478
    .end local v5    # "count":I
    .end local v13    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v14    # "time":J
    .end local v18    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .end local v20    # "NSE":I
    .local v4, "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .restart local v6    # "NSE":I
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_14b
    move-object/from16 v18, v4

    move/from16 v20, v6

    move-object v13, v7

    .line 473
    .end local v4    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .end local v6    # "NSE":I
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v9    # "se":Landroid/os/BatteryStats$Uid$Sensor;
    .end local v10    # "sensorNumber":I
    .end local v11    # "sensorType":I
    .end local v12    # "timer":Landroid/os/BatteryStats$Timer;
    .restart local v13    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v18    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .restart local v20    # "NSE":I
    :goto_150
    add-int/lit8 v8, v8, 0x1

    move-object v7, v13

    move-object/from16 v4, v18

    move/from16 v6, v20

    goto :goto_10f

    .end local v13    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v18    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .end local v20    # "NSE":I
    .restart local v4    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .restart local v6    # "NSE":I
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_158
    move-object/from16 v18, v4

    move/from16 v20, v6

    move-object v13, v7

    .end local v4    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .end local v6    # "NSE":I
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v13    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v18    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .restart local v20    # "NSE":I
    goto :goto_161

    .line 471
    .end local v8    # "ise":I
    .end local v13    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .end local v18    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .end local v20    # "NSE":I
    .restart local v4    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .restart local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    :cond_15e
    move-object/from16 v18, v4

    move-object v13, v7

    .line 490
    .end local v4    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    .end local v7    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v13    # "processStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Proc;>;"
    .restart local v18    # "sensorStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<+Landroid/os/BatteryStats$Uid$Sensor;>;"
    :goto_161
    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-virtual {v0, v4, v5}, Landroid/os/BatteryStats$Uid;->getNetworkActivityBytes(II)J

    move-result-wide v6

    .line 492
    .local v6, "mobileRx":J
    const/4 v4, 0x1

    invoke-virtual {v0, v4, v5}, Landroid/os/BatteryStats$Uid;->getNetworkActivityBytes(II)J

    move-result-wide v8

    .line 494
    .local v8, "mobileTx":J
    invoke-virtual {v0, v5, v5}, Landroid/os/BatteryStats$Uid;->getNetworkActivityBytes(II)J

    move-result-wide v10

    .line 496
    .local v10, "wifiRx":J
    const/4 v4, 0x3

    invoke-virtual {v0, v4, v5}, Landroid/os/BatteryStats$Uid;->getNetworkActivityBytes(II)J

    move-result-wide v14

    .line 498
    .local v14, "wifiTx":J
    add-long v4, v6, v10

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mTcpBytesReceived:J

    .line 499
    add-long v4, v8, v14

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mTcpBytesSent:J

    .line 501
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_17e
    sget v5, Landroid/os/BatteryStats$Uid;->NUM_USER_ACTIVITY_TYPES:I

    if-ge v4, v5, :cond_18e

    .line 502
    iget-object v5, v3, Landroid/os/MotoBatteryStats$UidData;->mUserActivityCount:[I

    const/4 v12, 0x2

    invoke-virtual {v0, v4, v12}, Landroid/os/BatteryStats$Uid;->getUserActivityCount(II)I

    move-result v16

    aput v16, v5, v4

    .line 501
    add-int/lit8 v4, v4, 0x1

    goto :goto_17e

    .line 504
    .end local v4    # "i":I
    :cond_18e
    invoke-virtual/range {p1 .. p1}, Landroid/os/BatteryStats$Uid;->getWakelockStats()Landroid/util/ArrayMap;

    move-result-object v4

    .line 505
    .local v4, "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_19a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_21e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 506
    .local v12, "wlockEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v4

    .end local v4    # "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    .local v17, "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    move-object/from16 v4, v16

    check-cast v4, Ljava/lang/String;

    .line 507
    .local v4, "name":Ljava/lang/String;
    move-object/from16 v16, v5

    iget-object v5, v3, Landroid/os/MotoBatteryStats$UidData;->mWakelockCounts:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    .line 508
    .local v5, "mWakelockCounts":[I
    move-wide/from16 v20, v6

    .end local v6    # "mobileRx":J
    .local v20, "mobileRx":J
    iget-object v6, v3, Landroid/os/MotoBatteryStats$UidData;->mWakelockTimes:Ljava/util/HashMap;

    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [J

    .line 509
    .local v6, "mWakelockTimes":[J
    if-nez v5, :cond_1d0

    .line 510
    sget-object v7, Landroid/os/MotoBatteryStats;->WAKE_TYPES:[I

    array-length v7, v7

    new-array v5, v7, [I

    .line 511
    iget-object v7, v3, Landroid/os/MotoBatteryStats$UidData;->mWakelockCounts:Ljava/util/HashMap;

    invoke-virtual {v7, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    :cond_1d0
    if-nez v6, :cond_1dc

    .line 514
    sget-object v7, Landroid/os/MotoBatteryStats;->WAKE_TYPES:[I

    array-length v7, v7

    new-array v6, v7, [J

    .line 515
    iget-object v7, v3, Landroid/os/MotoBatteryStats$UidData;->mWakelockTimes:Ljava/util/HashMap;

    invoke-virtual {v7, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    :cond_1dc
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/BatteryStats$Uid$Wakelock;

    .line 519
    .local v7, "wlock":Landroid/os/BatteryStats$Uid$Wakelock;
    const/16 v22, 0x0

    move-object/from16 v23, v4

    move/from16 v4, v22

    .local v4, "i":I
    .local v23, "name":Ljava/lang/String;
    :goto_1e8
    move-wide/from16 v24, v8

    .end local v8    # "mobileTx":J
    .local v24, "mobileTx":J
    sget-object v8, Landroid/os/MotoBatteryStats;->WAKE_TYPES:[I

    array-length v8, v8

    if-ge v4, v8, :cond_214

    .line 520
    sget-object v8, Landroid/os/MotoBatteryStats;->WAKE_TYPES:[I

    aget v8, v8, v4

    invoke-virtual {v7, v8}, Landroid/os/BatteryStats$Uid$Wakelock;->getWakeTime(I)Landroid/os/BatteryStats$Timer;

    move-result-object v8

    .line 521
    .local v8, "wakeTimer":Landroid/os/BatteryStats$Timer;
    if-nez v8, :cond_1fa

    goto :goto_20f

    .line 522
    :cond_1fa
    aget-wide v26, v6, v4

    const/4 v9, 0x2

    invoke-virtual {v8, v1, v2, v9}, Landroid/os/BatteryStats$Timer;->getTotalTimeLocked(JI)J

    move-result-wide v28

    add-long v26, v26, v28

    aput-wide v26, v6, v4

    .line 523
    aget v22, v5, v4

    invoke-virtual {v8, v9}, Landroid/os/BatteryStats$Timer;->getCountLocked(I)I

    move-result v26

    add-int v22, v22, v26

    aput v22, v5, v4

    .line 519
    .end local v8    # "wakeTimer":Landroid/os/BatteryStats$Timer;
    :goto_20f
    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v8, v24

    goto :goto_1e8

    .line 525
    .end local v4    # "i":I
    .end local v5    # "mWakelockCounts":[I
    .end local v6    # "mWakelockTimes":[J
    .end local v7    # "wlock":Landroid/os/BatteryStats$Uid$Wakelock;
    .end local v12    # "wlockEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    .end local v23    # "name":Ljava/lang/String;
    :cond_214
    move-object/from16 v5, v16

    move-object/from16 v4, v17

    move-wide/from16 v6, v20

    move-wide/from16 v8, v24

    goto/16 :goto_19a

    .line 527
    .end local v17    # "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    .end local v20    # "mobileRx":J
    .end local v24    # "mobileTx":J
    .local v4, "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    .local v6, "mobileRx":J
    .local v8, "mobileTx":J
    :cond_21e
    move-object/from16 v17, v4

    .end local v4    # "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    .restart local v17    # "wakelockStats":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;+Landroid/os/BatteryStats$Uid$Wakelock;>;"
    const/4 v4, 0x2

    invoke-virtual {v0, v1, v2, v4}, Landroid/os/BatteryStats$Uid;->getWifiMulticastTime(JI)J

    move-result-wide v5

    iput-wide v5, v3, Landroid/os/MotoBatteryStats$UidData;->mWifiMulticastTime:J

    .line 528
    invoke-virtual {v0, v1, v2, v4}, Landroid/os/BatteryStats$Uid;->getWifiRunningTime(JI)J

    move-result-wide v4

    iput-wide v4, v3, Landroid/os/MotoBatteryStats$UidData;->mWifiRunningTime:J

    .line 529
    return-object v3
.end method

.method static blacklist getForegroundActivityTotalTimeUs(Landroid/os/BatteryStats$Uid;J)J
    .registers 6
    .param p0, "uid"    # Landroid/os/BatteryStats$Uid;
    .param p1, "rawRealtimeUs"    # J

    .line 576
    invoke-virtual {p0}, Landroid/os/BatteryStats$Uid;->getForegroundActivityTimer()Landroid/os/BatteryStats$Timer;

    move-result-object v0

    .line 577
    .local v0, "timer":Landroid/os/BatteryStats$Timer;
    if-eqz v0, :cond_c

    .line 578
    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/os/BatteryStats$Timer;->getTotalTimeLocked(JI)J

    move-result-wide v1

    return-wide v1

    .line 581
    :cond_c
    const-wide/16 v1, 0x0

    return-wide v1
.end method

.method static blacklist getForegroundServiceTotalTimeUs(Landroid/os/BatteryStats$Uid;J)J
    .registers 6
    .param p0, "uid"    # Landroid/os/BatteryStats$Uid;
    .param p1, "rawRealtimeUs"    # J

    .line 567
    invoke-virtual {p0}, Landroid/os/BatteryStats$Uid;->getForegroundServiceTimer()Landroid/os/BatteryStats$Timer;

    move-result-object v0

    .line 568
    .local v0, "timer":Landroid/os/BatteryStats$Timer;
    if-eqz v0, :cond_c

    .line 569
    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/os/BatteryStats$Timer;->getTotalTimeLocked(JI)J

    move-result-wide v1

    return-wide v1

    .line 572
    :cond_c
    const-wide/16 v1, 0x0

    return-wide v1
.end method

.method private static blacklist getProcessBackgroundTimeMs(Landroid/os/BatteryStats$Uid;I)J
    .registers 8
    .param p0, "uid"    # Landroid/os/BatteryStats$Uid;
    .param p1, "which"    # I

    .line 559
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/os/MotoBatteryStats;->convertMsToUs(J)J

    move-result-wide v0

    .line 560
    .local v0, "rawRealTimeUs":J
    const/4 v2, 0x3

    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/os/BatteryStats$Uid;->getProcessStateTime(IJI)J

    move-result-wide v2

    .line 563
    .local v2, "timeUs":J
    invoke-static {v2, v3}, Landroid/os/MotoBatteryStats;->convertUsToMs(J)J

    move-result-wide v4

    return-wide v4
.end method

.method private static blacklist getProcessForegroundTimeMs(Landroid/os/BatteryStats$Uid;I)J
    .registers 8
    .param p0, "uid"    # Landroid/os/BatteryStats$Uid;
    .param p1, "which"    # I

    .line 553
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/os/MotoBatteryStats;->convertMsToUs(J)J

    move-result-wide v0

    .line 554
    .local v0, "rawRealTimeUs":J
    invoke-static {p0, p1, v0, v1}, Landroid/os/MotoBatteryStats;->getScreenUsageTimeMs(Landroid/os/BatteryStats$Uid;IJ)J

    move-result-wide v2

    .line 555
    invoke-static {p0, v0, v1}, Landroid/os/MotoBatteryStats;->getForegroundServiceTotalTimeUs(Landroid/os/BatteryStats$Uid;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/os/MotoBatteryStats;->convertUsToMs(J)J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 554
    return-wide v2
.end method

.method private static blacklist getScreenUsageTimeMs(Landroid/os/BatteryStats$Uid;I)J
    .registers 6
    .param p0, "uid"    # Landroid/os/BatteryStats$Uid;
    .param p1, "which"    # I

    .line 533
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/os/MotoBatteryStats;->convertMsToUs(J)J

    move-result-wide v0

    .line 534
    .local v0, "rawRealTimeUs":J
    invoke-static {p0, p1, v0, v1}, Landroid/os/MotoBatteryStats;->getScreenUsageTimeMs(Landroid/os/BatteryStats$Uid;IJ)J

    move-result-wide v2

    return-wide v2
.end method

.method private static blacklist getScreenUsageTimeMs(Landroid/os/BatteryStats$Uid;IJ)J
    .registers 12
    .param p0, "uid"    # Landroid/os/BatteryStats$Uid;
    .param p1, "which"    # I
    .param p2, "rawRealTimeUs"    # J

    .line 538
    const/4 v0, 0x0

    filled-new-array {v0}, [I

    move-result-object v1

    .line 540
    .local v1, "foregroundTypes":[I
    const-wide/16 v2, 0x0

    .line 541
    .local v2, "timeUs":J
    array-length v4, v1

    :goto_8
    if-ge v0, v4, :cond_14

    aget v5, v1, v0

    .line 542
    .local v5, "type":I
    invoke-virtual {p0, v5, p2, p3, p1}, Landroid/os/BatteryStats$Uid;->getProcessStateTime(IJI)J

    move-result-wide v6

    .line 543
    .local v6, "localTime":J
    add-long/2addr v2, v6

    .line 541
    .end local v5    # "type":I
    .end local v6    # "localTime":J
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 548
    :cond_14
    nop

    .line 549
    invoke-static {p0, p2, p3}, Landroid/os/MotoBatteryStats;->getForegroundActivityTotalTimeUs(Landroid/os/BatteryStats$Uid;J)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 548
    invoke-static {v4, v5}, Landroid/os/MotoBatteryStats;->convertUsToMs(J)J

    move-result-wide v4

    return-wide v4
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 203
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAwakeTimeBattery()J
    .registers 3

    .line 335
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mAwakeTimeBattery:J

    return-wide v0
.end method

.method public blacklist getAwakeTimePlugged()J
    .registers 3

    .line 339
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mAwakeTimePlugged:J

    return-wide v0
.end method

.method public blacklist getBatteryCurtime()J
    .registers 3

    .line 287
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryCurtime:J

    return-wide v0
.end method

.method public blacklist getBatteryRealtime()J
    .registers 3

    .line 347
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryRealtime:J

    return-wide v0
.end method

.method public blacklist getBatteryUptime()J
    .registers 3

    .line 343
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryUptime:J

    return-wide v0
.end method

.method public blacklist getCpuSpeedSteps(III)I
    .registers 5
    .param p1, "cluster"    # I
    .param p2, "step"    # I
    .param p3, "which"    # I

    .line 247
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDataConnectionCount()[J
    .registers 2

    .line 399
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    return-object v0
.end method

.method public blacklist getDataConnectionTime()[J
    .registers 2

    .line 395
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    return-object v0
.end method

.method public blacklist getDischargeAmountScreenOff()I
    .registers 2

    .line 379
    iget v0, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOff:I

    return v0
.end method

.method public blacklist getDischargeAmountScreenOn()I
    .registers 2

    .line 375
    iget v0, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOn:I

    return v0
.end method

.method public blacklist getGlobalWifiRunningTime()J
    .registers 3

    .line 331
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mGlobalWifiRunningTime:J

    return-wide v0
.end method

.method public blacklist getHighDischargeAmountSinceCharge()I
    .registers 2

    .line 371
    iget v0, p0, Landroid/os/MotoBatteryStats;->mHighDischargeAmountSinceCharge:I

    return v0
.end method

.method public blacklist getIdleModeCount()I
    .registers 2

    .line 315
    iget v0, p0, Landroid/os/MotoBatteryStats;->mIdleModeCount:I

    return v0
.end method

.method public blacklist getIdleModeTime()J
    .registers 3

    .line 311
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mIdleModeTime:J

    return-wide v0
.end method

.method public blacklist getInteractiveTime()J
    .registers 3

    .line 307
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mInteractiveTime:J

    return-wide v0
.end method

.method public blacklist getLowDischargeAmountSinceCharge()I
    .registers 2

    .line 367
    iget v0, p0, Landroid/os/MotoBatteryStats;->mLowDischargeAmountSinceCharge:I

    return v0
.end method

.method public blacklist getMobileTcpBytesReceived()J
    .registers 3

    .line 355
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesReceived:J

    return-wide v0
.end method

.method public blacklist getMobileTcpBytesSent()J
    .registers 3

    .line 351
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesSent:J

    return-wide v0
.end method

.method public blacklist getPhoneOnTime()J
    .registers 3

    .line 319
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mPhoneOnTime:J

    return-wide v0
.end method

.method public blacklist getRadioDataUptime()J
    .registers 3

    .line 295
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptime:J

    return-wide v0
.end method

.method public blacklist getRadioDataUptimeCount()I
    .registers 2

    .line 299
    iget v0, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptimeCount:I

    return v0
.end method

.method public blacklist getScreenBrightnessTime()[J
    .registers 2

    .line 383
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    return-object v0
.end method

.method public blacklist getScreenOnTime()J
    .registers 3

    .line 303
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mScreenOnTime:J

    return-wide v0
.end method

.method public blacklist getSignalScanningTime()J
    .registers 3

    .line 323
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mSignalScanningTime:J

    return-wide v0
.end method

.method public blacklist getSignalStrengthCount()[J
    .registers 2

    .line 391
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    return-object v0
.end method

.method public blacklist getSignalStrengthTime()[J
    .registers 2

    .line 387
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    return-object v0
.end method

.method public blacklist getTotalTcpBytesReceived()J
    .registers 3

    .line 363
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesReceived:J

    return-wide v0
.end method

.method public blacklist getTotalTcpBytesSent()J
    .registers 3

    .line 359
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesSent:J

    return-wide v0
.end method

.method public blacklist getUidData()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/os/MotoBatteryStats$UidData;",
            ">;"
        }
    .end annotation

    .line 403
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    return-object v0
.end method

.method public blacklist getUnPlugTime()J
    .registers 3

    .line 291
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mUnPlugTime:J

    return-wide v0
.end method

.method public blacklist getWifiOnTime()J
    .registers 3

    .line 327
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mWifiOnTime:J

    return-wide v0
.end method

.method public blacklist setAwakeTimeBattery(J)V
    .registers 3
    .param p1, "mAwakeTimeBattery"    # J

    .line 407
    iput-wide p1, p0, Landroid/os/MotoBatteryStats;->mAwakeTimeBattery:J

    .line 408
    return-void
.end method

.method public blacklist setAwakeTimePlugged(J)V
    .registers 3
    .param p1, "mAwakeTimePlugged"    # J

    .line 411
    iput-wide p1, p0, Landroid/os/MotoBatteryStats;->mAwakeTimePlugged:J

    .line 412
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MotoBatteryStats{mBatteryCurtime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mBatteryCurtime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUnPlugTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mUnPlugTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRadioDataUptime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRadioDataUptimeCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptimeCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mScreenOnTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mScreenOnTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mInteractiveTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mInteractiveTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIdleModeTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mIdleModeTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIdleModeCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/MotoBatteryStats;->mIdleModeCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPhoneOnTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mPhoneOnTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSignalScanningTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mSignalScanningTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mWifiOnTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mWifiOnTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mGlobalWifiRunningTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mGlobalWifiRunningTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAwakeTimeBattery="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mAwakeTimeBattery:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAwakeTimePlugged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mAwakeTimePlugged:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mBatteryUptime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mBatteryUptime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mBatteryRealtime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mBatteryRealtime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMobileTcpBytesSent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesSent:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMobileTcpBytesReceived="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesReceived:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTotalTcpBytesSent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesSent:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTotalTcpBytesReceived="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesReceived:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLowDischargeAmountSinceCharge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/MotoBatteryStats;->mLowDischargeAmountSinceCharge:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mHighDischargeAmountSinceCharge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/MotoBatteryStats;->mHighDischargeAmountSinceCharge:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDischargeAmountScreenOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDischargeAmountScreenOff="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOff:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mScreenBrightnessTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    .line 277
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSignalStrengthTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    .line 278
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSignalStrengthCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    .line 279
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDataConnectionTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    .line 280
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDataConnectionCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    .line 281
    invoke-static {v1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUidData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 252
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 208
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryCurtime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 209
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mUnPlugTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 210
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 211
    iget v0, p0, Landroid/os/MotoBatteryStats;->mRadioDataUptimeCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 212
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mScreenOnTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 213
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mInteractiveTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 214
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mIdleModeTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 215
    iget v0, p0, Landroid/os/MotoBatteryStats;->mIdleModeCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 216
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mPhoneOnTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 217
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mSignalScanningTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 218
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mWifiOnTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 219
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mGlobalWifiRunningTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 220
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mAwakeTimeBattery:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 221
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mAwakeTimePlugged:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 222
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryUptime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 223
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mBatteryRealtime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 224
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesSent:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 225
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mMobileTcpBytesReceived:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 226
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesSent:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 227
    iget-wide v0, p0, Landroid/os/MotoBatteryStats;->mTotalTcpBytesReceived:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 228
    iget v0, p0, Landroid/os/MotoBatteryStats;->mLowDischargeAmountSinceCharge:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 229
    iget v0, p0, Landroid/os/MotoBatteryStats;->mHighDischargeAmountSinceCharge:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 230
    iget v0, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOn:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 231
    iget v0, p0, Landroid/os/MotoBatteryStats;->mDischargeAmountScreenOff:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mScreenBrightnessTime:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 234
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthTime:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 235
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mSignalStrengthCount:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 236
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionTime:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 237
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mDataConnectionCount:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 238
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_a3

    .line 239
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 240
    iget-object v0, p0, Landroid/os/MotoBatteryStats;->mUidData:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeSerializable(Ljava/io/Serializable;)V

    goto :goto_a7

    .line 242
    :cond_a3
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 244
    :goto_a7
    return-void
.end method
