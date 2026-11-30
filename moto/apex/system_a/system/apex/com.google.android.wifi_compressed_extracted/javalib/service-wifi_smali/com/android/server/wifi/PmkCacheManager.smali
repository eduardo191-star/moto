.class public Lcom/android/server/wifi/PmkCacheManager;
.super Ljava/lang/Object;
.source "PmkCacheManager.java"


# static fields
.field static final PMK_CACHE_EXPIRATION_ALARM_TAG:Ljava/lang/String; = "PMK_CACHE_EXPIRATION_TIMER"


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mLock:Ljava/lang/Object;

.field private mPmkCacheEntries:Landroid/util/SparseArray;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$9jvTRcCIvNVZllqG_WJQ4IB4Wm0(Lcom/android/server/wifi/PmkCacheManager;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/PmkCacheManager;->lambda$updatePmkCacheExpiration$2(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fd-iDPEeAneimAS5C4S9tG02-Q8(JLcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;)Z
    .registers 3

    .line 223
    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->isValid(J)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$jqwts32RF032UFVWRGZKG_twrNg(Lcom/android/server/wifi/PmkCacheManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/PmkCacheManager;->lambda$updatePmkCacheExpiration$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$rH0P-qNMu3Df9ljZEYf0ufv8Fu8(Landroid/net/MacAddress;Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;)Z
    .registers 2

    .line 165
    iget-object p1, p1, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->macAddress:Landroid/net/MacAddress;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public constructor <init>(Lcom/android/server/wifi/Clock;Landroid/os/Handler;)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mVerboseLoggingEnabled:Z

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mLock:Ljava/lang/Object;

    .line 46
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    .line 50
    iput-object p1, p0, Lcom/android/server/wifi/PmkCacheManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 51
    iput-object p2, p0, Lcom/android/server/wifi/PmkCacheManager;->mEventHandler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$updatePmkCacheExpiration$2(Ljava/lang/Integer;)V
    .registers 2

    .line 234
    iget-object p0, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method private synthetic lambda$updatePmkCacheExpiration$3()V
    .registers 1

    .line 247
    invoke-virtual {p0}, Lcom/android/server/wifi/PmkCacheManager;->updatePmkCacheExpiration()V

    return-void
.end method


# virtual methods
.method public add(Landroid/net/MacAddress;ILandroid/net/MacAddress;JLjava/util/ArrayList;)Z
    .registers 15

    .line 66
    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, -0x1

    const/4 v2, 0x0

    if-ne v0, p2, :cond_d

    .line 67
    :try_start_7
    monitor-exit v1

    return v2

    :catchall_9
    move-exception v0

    move-object p0, v0

    goto/16 :goto_e1

    :cond_d
    if-nez p1, :cond_18

    .line 69
    const-string p0, "PmkCacheManager"

    const-string p1, "Omit PMK cache due to no valid MAC address"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    monitor-exit v1

    return v2

    :cond_18
    if-nez p6, :cond_23

    .line 73
    const-string p0, "PmkCacheManager"

    const-string p1, "Omit PMK cache due to null entry."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    monitor-exit v1

    return v2

    .line 76
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    cmp-long v0, v3, p4

    if-ltz v0, :cond_39

    .line 78
    const-string p0, "PmkCacheManager"

    const-string p1, "Omit expired PMK cache."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    monitor-exit v1

    return v2

    .line 82
    :cond_39
    new-instance v2, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    move-object v3, p1

    move-object v4, p3

    move-wide v6, p4

    move-object v5, p6

    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;-><init>(Landroid/net/MacAddress;Landroid/net/MacAddress;Ljava/util/ArrayList;J)V

    .line 84
    iget-object p1, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const/4 p3, 0x1

    if-nez p1, :cond_58

    .line 86
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 87
    iget-object p4, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {p4, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_b3

    :cond_58
    const/4 p4, 0x0

    if-eqz v4, :cond_8d

    .line 93
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_5f
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-eqz p6, :cond_74

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    .line 94
    iget-object v0, p6, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->bssid:Landroid/net/MacAddress;

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    move-object p4, p6

    :cond_74
    if-eqz p4, :cond_b3

    .line 100
    invoke-static {p4, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_89

    .line 101
    iget-boolean p0, p0, Lcom/android/server/wifi/PmkCacheManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_87

    .line 102
    const-string p0, "PmkCacheManager"

    const-string p1, "PMK entry exists for the BSSID, skip it."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :cond_87
    monitor-exit v1

    return p3

    .line 106
    :cond_89
    invoke-interface {p1, p4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_b3

    .line 109
    :cond_8d
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_91
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-eqz p6, :cond_a4

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    .line 110
    invoke-static {p6, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    move-object p4, p6

    :cond_a4
    if-eqz p4, :cond_b3

    .line 116
    iget-boolean p0, p0, Lcom/android/server/wifi/PmkCacheManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_b1

    .line 117
    const-string p0, "PmkCacheManager"

    const-string p1, "PMK entry exists, skip it."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :cond_b1
    monitor-exit v1

    return p3

    .line 124
    :cond_b3
    :goto_b3
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    iget-boolean p4, p0, Lcom/android/server/wifi/PmkCacheManager;->mVerboseLoggingEnabled:Z

    if-eqz p4, :cond_dc

    .line 126
    const-string p4, "PmkCacheManager"

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "Network "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " PmkCache Count: "

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    :cond_dc
    invoke-virtual {p0}, Lcom/android/server/wifi/PmkCacheManager;->updatePmkCacheExpiration()V

    .line 129
    monitor-exit v1

    return p3

    .line 130
    :goto_e1
    monitor-exit v1
    :try_end_e2
    .catchall {:try_start_7 .. :try_end_e2} :catchall_9

    throw p0
.end method

.method public get(I)Ljava/util/List;
    .registers 7

    .line 182
    iget-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 183
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v2, p1, :cond_13

    .line 184
    monitor-exit v0

    return-object v3

    :catchall_11
    move-exception p0

    goto :goto_43

    :cond_13
    if-nez v1, :cond_17

    .line 185
    monitor-exit v0

    return-object v3

    .line 187
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/PmkCacheManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p0

    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 188
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 189
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_29
    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    .line 190
    invoke-virtual {v3, p0, p1}, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->isValid(J)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 191
    iget-object v3, v3, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->data:Ljava/util/ArrayList;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29

    .line 194
    :cond_41
    monitor-exit v0

    return-object v2

    .line 195
    :goto_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_3 .. :try_end_44} :catchall_11

    throw p0
.end method

.method public remove(I)Z
    .registers 5

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v1, p1, :cond_b

    .line 141
    :try_start_7
    monitor-exit v0

    return v2

    :catchall_9
    move-exception p0

    goto :goto_20

    .line 142
    :cond_b
    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-nez v1, :cond_15

    monitor-exit v0

    return v2

    .line 144
    :cond_15
    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 145
    invoke-virtual {p0}, Lcom/android/server/wifi/PmkCacheManager;->updatePmkCacheExpiration()V

    const/4 p0, 0x1

    .line 146
    monitor-exit v0

    return p0

    .line 147
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_9

    throw p0
.end method

.method public remove(ILandroid/net/MacAddress;)Z
    .registers 6

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v1, p1, :cond_b

    .line 161
    :try_start_7
    monitor-exit v0

    return v2

    :catchall_9
    move-exception p0

    goto :goto_2b

    .line 162
    :cond_b
    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_17

    .line 163
    monitor-exit v0

    return v2

    .line 165
    :cond_17
    new-instance v2, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda3;

    invoke-direct {v2, p2}, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda3;-><init>(Landroid/net/MacAddress;)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 167
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_28

    .line 168
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/PmkCacheManager;->remove(I)Z

    :cond_28
    const/4 p0, 0x1

    .line 170
    monitor-exit v0

    return p0

    .line 171
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_7 .. :try_end_2c} :catchall_9

    throw p0
.end method

.method updatePmkCacheExpiration()V
    .registers 16

    .line 207
    const-string v0, "Update PMK cache expiration at "

    iget-object v1, p0, Lcom/android/server/wifi/PmkCacheManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 208
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/PmkCacheManager;->mEventHandler:Landroid/os/Handler;

    const-string v3, "PMK_CACHE_EXPIRATION_TIMER"

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 210
    iget-object v2, p0, Lcom/android/server/wifi/PmkCacheManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 212
    iget-boolean v6, p0, Lcom/android/server/wifi/PmkCacheManager;->mVerboseLoggingEnabled:Z

    if-eqz v6, :cond_2e

    .line 213
    const-string v6, "PmkCacheManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    :catchall_2b
    move-exception p0

    goto/16 :goto_c4

    .line 216
    :cond_2e
    :goto_2e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide v6, 0x7fffffffffffffffL

    const/4 v8, 0x0

    move-wide v9, v6

    .line 217
    :goto_3a
    iget-object v11, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v11}, Landroid/util/SparseArray;->size()I

    move-result v11

    if-ge v8, v11, :cond_84

    .line 218
    iget-object v11, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v11, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v11

    .line 219
    iget-object v12, p0, Lcom/android/server/wifi/PmkCacheManager;->mPmkCacheEntries:Landroid/util/SparseArray;

    invoke-virtual {v12, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    if-nez v12, :cond_53

    goto :goto_81

    .line 223
    :cond_53
    new-instance v13, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda0;

    invoke-direct {v13, v2, v3}, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-interface {v12, v13}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 224
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-nez v13, :cond_69

    .line 225
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_81

    .line 228
    :cond_69
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_6d
    :goto_6d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_81

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;

    .line 229
    iget-wide v12, v12, Lcom/android/server/wifi/PmkCacheManager$PmkCacheStoreData;->expirationTimeInSec:J

    cmp-long v14, v9, v12

    if-lez v14, :cond_6d

    move-wide v9, v12

    goto :goto_6d

    :cond_81
    :goto_81
    add-int/lit8 v8, v8, 0x1

    goto :goto_3a

    .line 234
    :cond_84
    new-instance v8, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda1;

    invoke-direct {v8, p0}, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/PmkCacheManager;)V

    invoke-interface {v0, v8}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    cmp-long v0, v9, v6

    if-nez v0, :cond_92

    .line 238
    monitor-exit v1

    return-void

    .line 241
    :cond_92
    iget-boolean v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_ac

    .line 242
    const-string v0, "PmkCacheManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PMK cache next expiration time: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_ac
    sub-long/2addr v9, v2

    mul-long/2addr v9, v4

    .line 245
    iget-object v0, p0, Lcom/android/server/wifi/PmkCacheManager;->mEventHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/PmkCacheManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/PmkCacheManager;)V

    const-string p0, "PMK_CACHE_EXPIRATION_TIMER"

    const-wide/16 v3, 0x0

    cmp-long v5, v9, v3

    if-lez v5, :cond_be

    goto :goto_bf

    :cond_be
    move-wide v9, v3

    :goto_bf
    invoke-virtual {v0, v2, p0, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 251
    monitor-exit v1

    return-void

    :goto_c4
    monitor-exit v1
    :try_end_c5
    .catchall {:try_start_5 .. :try_end_c5} :catchall_2b

    throw p0
.end method
