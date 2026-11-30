.class Lcom/android/server/wifi/TwtManager;
.super Ljava/lang/Object;
.source "TwtManager.java"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field mBlockedOuiSet:Landroid/util/ArraySet;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mCommandCallbacks:Landroid/util/SparseArray;

.field private final mHandler:Landroid/os/Handler;

.field private final mIdBitSet:Ljava/util/BitSet;

.field private mInterfaceName:Ljava/lang/String;

.field private final mMaxSessions:I

.field private final mStartOffset:I

.field private final mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mTwtSessionCallbacks:Landroid/util/SparseArray;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiNativeTwtEvents:Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;


# direct methods
.method public static synthetic $r8$lambda$KrElcdQo5ATPed_EdofvwGrNoxM(Lcom/android/server/wifi/TwtManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/TwtManager;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/TwtManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/TwtManager;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCallback(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->getCallback(I)Landroid/os/IInterface;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCallbackFromSession(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->getCallbackFromSession(I)Landroid/os/IInterface;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetOwnerUid(Lcom/android/server/wifi/TwtManager;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->getOwnerUid(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mregisterSession(Lcom/android/server/wifi/TwtManager;II)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/TwtManager;->registerSession(II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreset(Lcom/android/server/wifi/TwtManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->reset()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterCallback(Lcom/android/server/wifi/TwtManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->unregisterCallback(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterSession(Lcom/android/server/wifi/TwtManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->unregisterSession(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiNative;Landroid/os/Handler;Lcom/android/server/wifi/Clock;II)V
    .registers 9

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    .line 91
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    .line 99
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/TwtManager;->mBlockedOuiSet:Landroid/util/ArraySet;

    .line 102
    new-instance v0, Lcom/android/server/wifi/TwtManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/TwtManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/TwtManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/TwtManager;->mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 124
    iput-object p1, p0, Lcom/android/server/wifi/TwtManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 125
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getAlarmManager()Landroid/app/AlarmManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/TwtManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 126
    iput-object p4, p0, Lcom/android/server/wifi/TwtManager;->mHandler:Landroid/os/Handler;

    .line 127
    iput-object p5, p0, Lcom/android/server/wifi/TwtManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 128
    iput p6, p0, Lcom/android/server/wifi/TwtManager;->mMaxSessions:I

    .line 129
    new-instance p4, Ljava/util/BitSet;

    const/16 p5, 0x8

    invoke-direct {p4, p5}, Ljava/util/BitSet;-><init>(I)V

    iput-object p4, p0, Lcom/android/server/wifi/TwtManager;->mIdBitSet:Ljava/util/BitSet;

    .line 130
    iput p7, p0, Lcom/android/server/wifi/TwtManager;->mStartOffset:I

    .line 131
    iput-object p3, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 132
    new-instance p3, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;

    invoke-direct {p3, p0}, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;-><init>(Lcom/android/server/wifi/TwtManager;)V

    iput-object p3, p0, Lcom/android/server/wifi/TwtManager;->mWifiNativeTwtEvents:Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;

    .line 133
    new-instance p3, Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;

    const/4 p4, 0x0

    invoke-direct {p3, p0, p4}, Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;-><init>(Lcom/android/server/wifi/TwtManager;Lcom/android/server/wifi/TwtManager-IA;)V

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    .line 134
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f01001b

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    if-eqz p1, :cond_6d

    .line 137
    array-length p2, p1

    const/4 p3, 0x0

    :goto_5d
    if-ge p3, p2, :cond_6d

    aget p4, p1, p3

    .line 138
    iget-object p5, p0, Lcom/android/server/wifi/TwtManager;->mBlockedOuiSet:Landroid/util/ArraySet;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p5, p4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_5d

    :cond_6d
    return-void
.end method

.method private getCallback(I)Landroid/os/IInterface;
    .registers 5

    const/4 v0, 0x0

    .line 390
    :try_start_1
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/TwtManager$Callback;

    if-nez p0, :cond_c

    return-object v0

    .line 392
    :cond_c
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;
    :try_end_e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_e} :catch_f

    return-object p0

    :catch_f
    move-exception p0

    .line 394
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getCallback: invalid id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TwtManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private getCallbackFromSession(I)Landroid/os/IInterface;
    .registers 3

    .line 363
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 364
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/TwtManager$Callback;

    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    return-object p0
.end method

.method private getDefaultTwtCapabilities()Landroid/os/Bundle;
    .registers 4

    .line 160
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 161
    const-string v0, "key_requester"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 162
    const-string v0, "key_min_wake_duration"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 163
    const-string v0, "key_max_wake_duration"

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 164
    const-string v0, "key_min_wake_interval"

    const-wide/16 v1, -0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 165
    const-string v0, "key_max_wake_interval"

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p0
.end method

.method private static getDefaultTwtStats()Landroid/os/Bundle;
    .registers 3

    .line 170
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 171
    const-string v1, "key_avg_tx_pkt_count"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 172
    const-string v1, "key_avg_rx_pkt_count"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 173
    const-string v1, "key_avg_tx_pkt_size"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 174
    const-string v1, "key_avg_rx_pkt_size"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 175
    const-string v1, "key_avg_eosp_dur"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 176
    const-string v1, "key_eosp_count"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method private getOwnerUid(I)I
    .registers 4

    .line 375
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/TwtManager$Callback;

    iget p0, p0, Lcom/android/server/wifi/TwtManager$Callback;->mOwner:I
    :try_end_a
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p0

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getOwner: invalid id "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TwtManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method private handleExpirationsAndGetNextTimeout(J)J
    .registers 15

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide v1, 0x7fffffffffffffffL

    const/4 v3, 0x0

    move v4, v3

    .line 210
    :goto_c
    iget-object v5, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    const-wide/16 v6, 0x7d0

    if-ge v4, v5, :cond_4b

    .line 211
    iget-object v5, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/TwtManager$Callback;

    .line 212
    iget-wide v8, v5, Lcom/android/server/wifi/TwtManager$Callback;->mTimestamp:J

    sub-long v10, p1, v8

    cmp-long v6, v10, v6

    if-ltz v6, :cond_44

    .line 213
    iget-object v6, v5, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    iget-object v7, v5, Lcom/android/server/wifi/TwtManager$Callback;->mType:Lcom/android/server/wifi/TwtManager$CallbackType;

    const/16 v8, 0x8

    invoke-direct {p0, v6, v7, v8}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    .line 216
    iget-object v6, v5, Lcom/android/server/wifi/TwtManager$Callback;->mType:Lcom/android/server/wifi/TwtManager$CallbackType;

    sget-object v7, Lcom/android/server/wifi/TwtManager$CallbackType;->TEARDOWN:Lcom/android/server/wifi/TwtManager$CallbackType;

    if-ne v6, v7, :cond_3a

    .line 217
    iget v6, v5, Lcom/android/server/wifi/TwtManager$Callback;->mSessionId:I

    invoke-direct {p0, v6}, Lcom/android/server/wifi/TwtManager;->unregisterSession(I)V

    .line 219
    :cond_3a
    iget v5, v5, Lcom/android/server/wifi/TwtManager$Callback;->mId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48

    .line 221
    :cond_44
    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    :goto_48
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 224
    :cond_4b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_4f
    if-ge v3, v4, :cond_61

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 225
    invoke-direct {p0, v5}, Lcom/android/server/wifi/TwtManager;->unregisterCallback(I)V

    goto :goto_4f

    :cond_61
    cmp-long p0, v1, p1

    if-lez p0, :cond_68

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_68
    sub-long/2addr p1, v1

    sub-long/2addr v6, p1

    return-wide v6
.end method

.method private isEmpty()Z
    .registers 2

    .line 619
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_12

    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private isOuiBlockListed(Ljava/lang/String;)Z
    .registers 4

    .line 549
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mBlockedOuiSet:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 550
    :cond_a
    invoke-static {p1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p1

    .line 551
    aget-byte v0, p1, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p1, v0

    .line 552
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mBlockedOuiSet:Landroid/util/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private isRegisteredInterface(Ljava/lang/String;)Z
    .registers 2

    if-eqz p1, :cond_c

    .line 667
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private isSessionRegistered(I)Z
    .registers 2

    .line 353
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private isTwtCapable(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 543
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getTwtCapabilities(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    if-nez p0, :cond_d

    return v0

    .line 545
    :cond_d
    const-string p1, "key_requester"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isTwtSupported()Z
    .registers 2

    .line 537
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020072

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 103
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->startGarbageCollector()V

    return-void
.end method

.method private notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V
    .registers 5

    .line 185
    const-string p0, "TwtManager"

    if-nez p1, :cond_16

    .line 186
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "notifyFailure: null interface. Error code "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 190
    :cond_16
    :try_start_16
    sget-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

    if-ne p2, v0, :cond_26

    .line 191
    check-cast p1, Landroid/net/wifi/ITwtStatsListener;

    invoke-static {}, Lcom/android/server/wifi/TwtManager;->getDefaultTwtStats()Landroid/os/Bundle;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/net/wifi/ITwtStatsListener;->onResult(Landroid/os/Bundle;)V

    return-void

    :catch_24
    move-exception p1

    goto :goto_2c

    .line 193
    :cond_26
    check-cast p1, Landroid/net/wifi/ITwtCallback;

    invoke-interface {p1, p3}, Landroid/net/wifi/ITwtCallback;->onFailure(I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_2b} :catch_24

    return-void

    .line 196
    :goto_2c
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "notifyFailure: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private notifyTeardown(Landroid/net/wifi/ITwtCallback;I)V
    .registers 4

    .line 148
    const-string p0, "TwtManager"

    if-nez p1, :cond_16

    .line 149
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "notifyTeardown: null interface. Reason code "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 153
    :cond_16
    :try_start_16
    invoke-interface {p1, p2}, Landroid/net/wifi/ITwtCallback;->onTeardown(I)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception p1

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "notifyTeardown: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private registerCallback(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)I
    .registers 15

    const/4 v1, -0x1

    .line 254
    const-string v2, "TwtManager"

    if-nez p1, :cond_b

    .line 255
    const-string p0, "registerCallback: Null callback"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 258
    :cond_b
    sget-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    if-ne p2, v0, :cond_23

    iget-object v3, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    iget v4, p0, Lcom/android/server/wifi/TwtManager;->mMaxSessions:I

    if-lt v3, v4, :cond_23

    .line 259
    const-string p2, "registerCallback: Maximum sessions reached. Setup not allowed."

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x5

    .line 260
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return v1

    .line 264
    :cond_23
    iget-object v3, p0, Lcom/android/server/wifi/TwtManager;->mIdBitSet:Ljava/util/BitSet;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->nextClearBit(I)I

    move-result v3

    const/16 v5, 0x8

    if-lt v3, v5, :cond_38

    .line 266
    const-string p2, "registerCallback: No more simultaneous requests possible"

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x6

    .line 267
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return v1

    .line 271
    :cond_38
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mIdBitSet:Ljava/util/BitSet;

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->set(I)V

    .line 272
    iget v0, p0, Lcom/android/server/wifi/TwtManager;->mStartOffset:I

    add-int v7, v3, v0

    .line 274
    :try_start_41
    new-instance v5, Lcom/android/server/wifi/TwtManager$Callback;
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_43} :catch_84
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_41 .. :try_end_43} :catch_69

    move-object v6, p0

    move-object v8, p1

    move-object v9, p2

    move v10, p3

    :try_start_47
    invoke-direct/range {v5 .. v10}, Lcom/android/server/wifi/TwtManager$Callback;-><init>(Lcom/android/server/wifi/TwtManager;ILandroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    .line 275
    invoke-interface {v8}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-interface {p0, v5, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 276
    iget-object p0, v6, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, v7, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_56
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_56} :catch_66
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_47 .. :try_end_56} :catch_63

    .line 287
    iget-object p0, v6, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_62

    invoke-direct {v6}, Lcom/android/server/wifi/TwtManager;->startGarbageCollector()V

    :cond_62
    return v7

    :catch_63
    move-exception v0

    :goto_64
    move-object p0, v0

    goto :goto_6d

    :catch_66
    move-exception v0

    :goto_67
    move-object p0, v0

    goto :goto_88

    :catch_69
    move-exception v0

    move-object v6, p0

    move-object v8, p1

    goto :goto_64

    .line 282
    :goto_6d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "registerCallback: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    sget-object p0, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {v6, v8, p0, v4}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return v1

    :catch_84
    move-exception v0

    move-object v6, p0

    move-object v8, p1

    goto :goto_67

    .line 278
    :goto_88
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "registerCallback: Error on linkToDeath - "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    sget-object p0, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {v6, v8, p0, v4}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return v1
.end method

.method private registerInterface(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 654
    :cond_4
    iget-object v1, p0, Lcom/android/server/wifi/TwtManager;->mInterfaceName:Ljava/lang/String;

    const/4 v2, 0x1

    if-nez v1, :cond_c

    .line 655
    iput-object p1, p0, Lcom/android/server/wifi/TwtManager;->mInterfaceName:Ljava/lang/String;

    return v2

    .line 659
    :cond_c
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    return v2

    .line 662
    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Already registered to another interface "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TwtManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private registerSession(II)Z
    .registers 6

    .line 323
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/TwtManager$Callback;

    const/4 v1, 0x0

    .line 324
    const-string v2, "TwtManager"

    if-nez v0, :cond_1f

    .line 325
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "registerSession failed. Invalid id "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 328
    :cond_1f
    iget-object p1, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 329
    const-string p0, "registerSession failed. Session already exists"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 332
    :cond_2d
    iput p2, v0, Lcom/android/server/wifi/TwtManager$Callback;->mSessionId:I

    .line 333
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method private reset()V
    .registers 6

    .line 623
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 624
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->stopGarbageCollector()V

    const/4 v0, 0x0

    move v1, v0

    .line 626
    :goto_c
    iget-object v2, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    .line 627
    iget-object v2, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/TwtManager$Callback;

    .line 628
    iget-object v3, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    iget v4, v2, Lcom/android/server/wifi/TwtManager$Callback;->mSessionId:I

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 630
    iget-object v3, v2, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    invoke-interface {v3}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v3, v2, v0}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 632
    :cond_2f
    iget-object v3, v2, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    iget-object v2, v2, Lcom/android/server/wifi/TwtManager$Callback;->mType:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {p0, v3, v2, v0}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_39
    move v1, v0

    .line 636
    :goto_3a
    iget-object v2, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_5e

    .line 637
    iget-object v2, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/TwtManager$Callback;

    .line 638
    iget-object v3, v2, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    invoke-interface {v3}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v3, v2, v0}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 639
    iget-object v2, v2, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    check-cast v2, Landroid/net/wifi/ITwtCallback;

    const/4 v3, 0x2

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/TwtManager;->notifyTeardown(Landroid/net/wifi/ITwtCallback;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    .line 642
    :cond_5e
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 643
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 644
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mIdBitSet:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->clear()V

    .line 645
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->unregisterInterface()V

    return-void
.end method

.method private startGarbageCollector()V
    .registers 11

    .line 234
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/TwtManager;->handleExpirationsAndGetNextTimeout(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_11

    return-void

    .line 236
    :cond_11
    iget-object v3, p0, Lcom/android/server/wifi/TwtManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v2, p0, Lcom/android/server/wifi/TwtManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 237
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    add-long v5, v4, v0

    iget-object v8, p0, Lcom/android/server/wifi/TwtManager;->mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v9, p0, Lcom/android/server/wifi/TwtManager;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    .line 236
    const-string v7, "twtManagerAlarm"

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    return-void
.end method

.method private stopGarbageCollector()V
    .registers 2

    .line 242
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    return-void
.end method

.method private unregisterCallback(I)V
    .registers 5

    .line 299
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 301
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->stopGarbageCollector()V

    goto :goto_18

    :catch_16
    move-exception p0

    goto :goto_43

    .line 302
    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/TwtManager$Callback;

    .line 303
    iget-object v1, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    iget v2, v0, Lcom/android/server/wifi/TwtManager$Callback;->mSessionId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-nez v1, :cond_34

    .line 305
    iget-object v1, v0, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 307
    :cond_34
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mCommandCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 308
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mIdBitSet:Ljava/util/BitSet;

    iget p0, p0, Lcom/android/server/wifi/TwtManager;->mStartOffset:I

    sub-int p0, p1, p0

    invoke-virtual {v0, p0}, Ljava/util/BitSet;->clear(I)V
    :try_end_42
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_42} :catch_16

    return-void

    .line 310
    :goto_43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unregisterCallback: invalid id "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TwtManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private unregisterInterface()V
    .registers 2

    const/4 v0, 0x0

    .line 649
    iput-object v0, p0, Lcom/android/server/wifi/TwtManager;->mInterfaceName:Ljava/lang/String;

    return-void
.end method

.method private unregisterSession(I)V
    .registers 5

    .line 343
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_10

    .line 344
    const-string p0, "TwtManager"

    const-string p1, "unregisterSession failed. Session does not exist"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 347
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/TwtManager$Callback;

    .line 348
    iget-object v1, v0, Lcom/android/server/wifi/TwtManager$Callback;->mCallback:Landroid/os/IInterface;

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 349
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mTwtSessionCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->delete(I)V

    return-void
.end method


# virtual methods
.method public getStatsTwtSession(Ljava/lang/String;Landroid/net/wifi/ITwtStatsListener;I)V
    .registers 8

    .line 592
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->isRegisteredInterface(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x6

    if-nez v0, :cond_d

    .line 593
    sget-object p1, Lcom/android/server/wifi/TwtManager$CallbackType;->STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {p0, p2, p1, v1}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void

    .line 598
    :cond_d
    invoke-direct {p0, p3}, Lcom/android/server/wifi/TwtManager;->isSessionRegistered(I)Z

    move-result v0

    if-nez v0, :cond_19

    .line 599
    sget-object p1, Lcom/android/server/wifi/TwtManager$CallbackType;->STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {p0, p2, p1, v1}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void

    .line 604
    :cond_19
    sget-object v0, Lcom/android/server/wifi/TwtManager$CallbackType;->STATS:Lcom/android/server/wifi/TwtManager$CallbackType;

    .line 605
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 604
    invoke-direct {p0, p2, v0, v2}, Lcom/android/server/wifi/TwtManager;->registerCallback(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)I

    move-result v2

    if-gez v2, :cond_29

    .line 607
    invoke-direct {p0, p2, v0, v1}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void

    .line 611
    :cond_29
    iget-object v3, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v3, v2, p1, p3}, Lcom/android/server/wifi/WifiNative;->getStatsTwtSession(ILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_37

    .line 612
    invoke-direct {p0, v2}, Lcom/android/server/wifi/TwtManager;->unregisterCallback(I)V

    .line 613
    invoke-direct {p0, p2, v0, v1}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    :cond_37
    return-void
.end method

.method public getTwtCapabilities(Ljava/lang/String;Landroid/net/wifi/ITwtCapabilitiesListener;)V
    .registers 4

    if-eqz p1, :cond_19

    .line 487
    :try_start_2
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->isTwtSupported()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_19

    .line 491
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNative;->getTwtCapabilities(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_15

    .line 492
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->getDefaultTwtCapabilities()Landroid/os/Bundle;

    move-result-object p1

    .line 493
    :cond_15
    invoke-interface {p2, p1}, Landroid/net/wifi/ITwtCapabilitiesListener;->onResult(Landroid/os/Bundle;)V

    return-void

    .line 488
    :cond_19
    :goto_19
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->getDefaultTwtCapabilities()Landroid/os/Bundle;

    move-result-object p0

    invoke-interface {p2, p0}, Landroid/net/wifi/ITwtCapabilitiesListener;->onResult(Landroid/os/Bundle;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 495
    const-string p1, "TwtManager"

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public registerWifiNativeTwtEvents()V
    .registers 2

    .line 475
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/TwtManager;->mWifiNativeTwtEvents:Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->registerTwtCallbacks(Lcom/android/server/wifi/WifiNative$WifiTwtEvents;)V

    return-void
.end method

.method public setupTwtSession(Ljava/lang/String;Landroid/net/wifi/twt/TwtRequest;Landroid/net/wifi/ITwtCallback;ILjava/lang/String;)V
    .registers 8

    .line 510
    invoke-direct {p0}, Lcom/android/server/wifi/TwtManager;->isTwtSupported()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->isTwtCapable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_3f

    .line 515
    :cond_d
    invoke-direct {p0, p5}, Lcom/android/server/wifi/TwtManager;->isOuiBlockListed(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_1a

    .line 516
    sget-object p1, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    const/4 p2, 0x2

    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void

    .line 520
    :cond_1a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->registerInterface(Ljava/lang/String;)Z

    move-result p5

    const/4 v0, 0x6

    if-nez p5, :cond_27

    .line 521
    sget-object p1, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {p0, p3, p1, v0}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void

    .line 525
    :cond_27
    sget-object p5, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {p0, p3, p5, p4}, Lcom/android/server/wifi/TwtManager;->registerCallback(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)I

    move-result p4

    if-gez p4, :cond_30

    goto :goto_3e

    .line 529
    :cond_30
    iget-object v1, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v1, p4, p1, p2}, Lcom/android/server/wifi/WifiNative;->setupTwtSession(ILjava/lang/String;Landroid/net/wifi/twt/TwtRequest;)Z

    move-result p1

    if-nez p1, :cond_3e

    .line 530
    invoke-direct {p0, p4}, Lcom/android/server/wifi/TwtManager;->unregisterCallback(I)V

    .line 531
    invoke-direct {p0, p3, p5, v0}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    :cond_3e
    :goto_3e
    return-void

    .line 511
    :cond_3f
    :goto_3f
    sget-object p1, Lcom/android/server/wifi/TwtManager$CallbackType;->SETUP:Lcom/android/server/wifi/TwtManager$CallbackType;

    const/4 p2, 0x7

    invoke-direct {p0, p3, p1, p2}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void
.end method

.method public tearDownTwtSession(Ljava/lang/String;I)V
    .registers 8

    .line 562
    invoke-direct {p0, p2}, Lcom/android/server/wifi/TwtManager;->getCallbackFromSession(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ITwtCallback;

    if-nez v0, :cond_9

    goto :goto_31

    .line 566
    :cond_9
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager;->isRegisteredInterface(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x6

    if-nez v1, :cond_16

    .line 567
    sget-object p1, Lcom/android/server/wifi/TwtManager$CallbackType;->TEARDOWN:Lcom/android/server/wifi/TwtManager$CallbackType;

    invoke-direct {p0, v0, p1, v2}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    return-void

    .line 571
    :cond_16
    sget-object v1, Lcom/android/server/wifi/TwtManager$CallbackType;->TEARDOWN:Lcom/android/server/wifi/TwtManager$CallbackType;

    .line 572
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    .line 571
    invoke-direct {p0, v0, v1, v3}, Lcom/android/server/wifi/TwtManager;->registerCallback(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)I

    move-result v3

    if-gez v3, :cond_23

    goto :goto_31

    .line 576
    :cond_23
    iget-object v4, p0, Lcom/android/server/wifi/TwtManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v4, v3, p1, p2}, Lcom/android/server/wifi/WifiNative;->tearDownTwtSession(ILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_31

    .line 577
    invoke-direct {p0, v3}, Lcom/android/server/wifi/TwtManager;->unregisterCallback(I)V

    .line 578
    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/TwtManager;->notifyFailure(Landroid/os/IInterface;Lcom/android/server/wifi/TwtManager$CallbackType;I)V

    :cond_31
    :goto_31
    return-void
.end method
