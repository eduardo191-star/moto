.class public Lcom/android/server/uwb/UwbConfigStore;
.super Ljava/lang/Object;
.source "UwbConfigStore.java"


# static fields
.field public static final BUFFERED_WRITE_ALARM_TAG:Ljava/lang/String; = "WriteBufferAlarm"

.field private static final STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mBufferedWritePending:Z

.field private mCurrentUserId:I

.field private mDeferredUserUnlockRead:Z

.field private final mEventHandler:Landroid/os/Handler;

.field private mPendingStoreRead:Z

.field private mPendingUnlockStoreRead:Z

.field private final mSharedStores:Ljava/util/List;

.field private final mStoreDataList:Ljava/util/List;

.field private mUserStores:Ljava/util/List;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$ALgWVRdd9QBgKsdPpWUrt77mzlQ(Lcom/android/server/uwb/UwbConfigStore;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$gV03gFcZvIq5wltGMD0StFvSDe0(Ljava/io/PrintWriter;Lcom/android/server/uwb/UwbConfigStore$StoreFile;)V
    .registers 4

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->-$$Nest$fgetmFileName(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 768
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ", File Id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->-$$Nest$fgetmFileId(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tzi41ez3KR5NyrmhMqOZhAuO7Fo(Lcom/android/server/uwb/UwbConfigStore$StoreFile;Lcom/android/server/uwb/UwbConfigStore$StoreData;)Z
    .registers 2

    .line 519
    invoke-interface {p1}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->getStoreFileId()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->getFileId()I

    move-result p0

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 119
    new-instance v0, Lcom/android/server/uwb/UwbConfigStore$1;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbConfigStore$1;-><init>()V

    sput-object v0, Lcom/android/server/uwb/UwbConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/uwb/UwbInjector;Ljava/util/List;)V
    .registers 6

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 152
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWritePending:Z

    .line 156
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingStoreRead:Z

    .line 160
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mDeferredUserUnlockRead:Z

    .line 164
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iput v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    const/4 v0, 0x1

    .line 170
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingUnlockStoreRead:Z

    .line 174
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mVerboseLoggingEnabled:Z

    .line 183
    new-instance v0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/UwbConfigStore;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 215
    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mAlarmManager:Landroid/app/AlarmManager;

    .line 216
    iput-object p2, p0, Lcom/android/server/uwb/UwbConfigStore;->mEventHandler:Landroid/os/Handler;

    .line 217
    iput-object p3, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 218
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mStoreDataList:Ljava/util/List;

    .line 221
    iput-object p4, p0, Lcom/android/server/uwb/UwbConfigStore;->mSharedStores:Ljava/util/List;

    const/4 p1, 0x0

    .line 224
    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    return-void
.end method

.method private static createFile(Ljava/io/File;I)Lcom/android/server/uwb/UwbConfigStore$StoreFile;
    .registers 4

    .line 461
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_21

    .line 462
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v0

    if-nez v0, :cond_21

    .line 463
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Could not create store directory "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbConfigStore"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 467
    :cond_21
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/android/server/uwb/UwbConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 468
    new-instance p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    invoke-direct {p0, v0, p1}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;-><init>(Ljava/io/File;I)V

    return-object p0
.end method

.method private static createFiles(Ljava/io/File;Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 473
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 474
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 476
    invoke-static {p0, v1}, Lcom/android/server/uwb/UwbConfigStore;->createFile(Ljava/io/File;I)Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    move-result-object v1

    if-nez v1, :cond_21

    const/4 p0, 0x0

    return-object p0

    .line 480
    :cond_21
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_25
    return-object v0
.end method

.method public static createSharedFiles()Ljava/util/List;
    .registers 2

    .line 493
    invoke-static {}, Lcom/android/server/uwb/UwbInjector;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 494
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 492
    invoke-static {v0, v1}, Lcom/android/server/uwb/UwbConfigStore;->createFiles(Ljava/io/File;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static createUserFiles(I)Ljava/util/List;
    .registers 2

    .line 508
    invoke-static {p0}, Lcom/android/server/uwb/UwbInjector;->getCredentialProtectedDataDirForUser(I)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x1

    .line 509
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 507
    invoke-static {p0, v0}, Lcom/android/server/uwb/UwbConfigStore;->createFiles(Ljava/io/File;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private deserializeData([BLcom/android/server/uwb/UwbConfigStore$StoreFile;)V
    .registers 6

    .line 732
    invoke-direct {p0, p2}, Lcom/android/server/uwb/UwbConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p2

    if-nez p1, :cond_a

    .line 734
    invoke-direct {p0, p2}, Lcom/android/server/uwb/UwbConfigStore;->indicateNoDataForStoreDatas(Ljava/util/Collection;)V

    return-void

    .line 738
    :cond_a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 741
    :try_start_f
    invoke-static {p1}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->parseFrom([B)Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    move-result-object p1
    :try_end_13
    .catch Lcom/android/x/uwb/com/google/protobuf/InvalidProtocolBufferException; {:try_start_f .. :try_end_13} :catch_38

    .line 746
    iget-object v1, p0, Lcom/android/server/uwb/UwbConfigStore;->mStoreDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    .line 747
    invoke-interface {v2, p1}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->deserializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;)V

    .line 748
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 752
    :cond_2c
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 753
    invoke-interface {p1, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 754
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->indicateNoDataForStoreDatas(Ljava/util/Collection;)V

    return-void

    .line 743
    :catch_38
    const-string p0, "UwbConfigStore"

    const-string p1, "Wrong Uwb config proto version"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleUserUnlockOrSwitch(I)V
    .registers 4

    .line 301
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Loading from store after user switch/unlock for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbConfigStore"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->loadFromUserStoreAfterUnlockOrSwitch(I)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    .line 306
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->saveToStore(Z)Z

    const/4 p1, 0x0

    .line 307
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingUnlockStoreRead:Z

    :cond_24
    return-void
.end method

.method private hasNewDataToSerialize(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Z
    .registers 2

    .line 528
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p0

    .line 529
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private indicateNoDataForStoreDatas(Ljava/util/Collection;)V
    .registers 3

    .line 719
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    const/4 v0, 0x0

    .line 720
    invoke-interface {p1, v0}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->deserializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;)V

    goto :goto_4

    :cond_15
    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 186
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->writeBufferedData()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 188
    const-string v0, "UwbConfigStore"

    const-string v1, "Buffered write failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private loadFromUserStoreAfterUnlockOrSwitch(I)Z
    .registers 4

    .line 325
    const-string v0, "UwbConfigStore"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p1}, Lcom/android/server/uwb/UwbConfigStore;->createUserFiles(I)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_11

    .line 327
    const-string p0, "Failed to create user store files"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :catch_f
    move-exception p0

    goto :goto_16

    .line 330
    :cond_11
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->switchUserStoresAndRead(Ljava/util/List;)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_14} :catch_f
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_14} :catch_f

    const/4 p0, 0x1

    return p0

    .line 332
    :goto_16
    const-string p1, "Reading from new store failed. All saved private networks are lost!"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private readFromUserStoreFiles()V
    .registers 4

    .line 650
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 651
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->readRawData()[B

    move-result-object v2

    .line 652
    invoke-direct {p0, v2, v1}, Lcom/android/server/uwb/UwbConfigStore;->deserializeData([BLcom/android/server/uwb/UwbConfigStore$StoreFile;)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method private resetStoreData(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)V
    .registers 2

    .line 712
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    .line 713
    invoke-interface {p1}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->resetData()V

    goto :goto_8

    :cond_18
    return-void
.end method

.method private retrieveStoreDataListForStoreFile(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/util/List;
    .registers 3

    .line 517
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore;->mStoreDataList:Ljava/util/List;

    .line 518
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)V

    .line 519
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 520
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private serializeData(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)[B
    .registers 3

    .line 585
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p0

    .line 586
    invoke-static {}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;->newBuilder()Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 587
    invoke-virtual {p1, v0}, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;->setVersion(I)Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;

    .line 588
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    .line 589
    invoke-interface {v0, p1}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->serializeData(Lcom/android/proto/uwb/UwbConfigProto$UwbConfig$Builder;)V

    goto :goto_10

    .line 591
    :cond_20
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/x/uwb/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/proto/uwb/UwbConfigProto$UwbConfig;

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private startBufferedWriteAlarm()V
    .registers 9

    .line 598
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWritePending:Z

    if-nez v0, :cond_1d

    .line 599
    iget-object v1, p0, Lcom/android/server/uwb/UwbConfigStore;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 600
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    add-long v3, v2, v4

    iget-object v6, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v7, p0, Lcom/android/server/uwb/UwbConfigStore;->mEventHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    .line 599
    const-string v5, "WriteBufferAlarm"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 602
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWritePending:Z

    :cond_1d
    return-void
.end method

.method private stopBufferedWriteAlarm()V
    .registers 3

    .line 610
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWritePending:Z

    if-eqz v0, :cond_e

    .line 611
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 612
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWritePending:Z

    :cond_e
    return-void
.end method

.method private writeBufferedData()V
    .registers 5

    .line 621
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->stopBufferedWriteAlarm()V

    .line 623
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 624
    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigStore;->mSharedStores:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 625
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->writeBufferedRawData()V

    goto :goto_f

    .line 627
    :cond_1f
    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v2, :cond_37

    .line 628
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 629
    invoke-virtual {v3}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->writeBufferedRawData()V

    goto :goto_27

    .line 632
    :cond_37
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 633
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Writing to stores completed in "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UwbConfigStore"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method clearInternalDataForUser()V
    .registers 4

    .line 385
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v0, :cond_2c

    .line 386
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 387
    invoke-direct {p0, v1}, Lcom/android/server/uwb/UwbConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/util/List;

    move-result-object v1

    .line 388
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    .line 389
    invoke-interface {v2}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->resetData()V

    goto :goto_1c

    :cond_2c
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 761
    const-string p1, "---- Dump of UwbConfigStore ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 762
    const-string p3, "UwbConfigStore - Store File Begin ----"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p3, 0x2

    .line 763
    new-array p3, p3, [Ljava/util/List;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/android/server/uwb/UwbConfigStore;->mSharedStores:Ljava/util/List;

    aput-object v1, p3, v0

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    aput-object v1, p3, v0

    invoke-static {p3}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda0;-><init>()V

    .line 764
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda1;-><init>()V

    .line 765
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p3

    new-instance v0, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lcom/android/server/uwb/UwbConfigStore$$ExternalSyntheticLambda2;-><init>(Ljava/io/PrintWriter;)V

    .line 766
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 770
    const-string p3, "UwbConfigStore - Store Data Begin ----"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 771
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore;->mStoreDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/uwb/UwbConfigStore$StoreData;

    .line 772
    const-string v0, "StoreData =>"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 773
    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p3}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 775
    const-string v0, ", "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 776
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "File Id: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p3}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->getStoreFileId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 777
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 778
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File Name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/android/server/uwb/UwbConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    invoke-interface {p3}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->getStoreFileId()I

    move-result p3

    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_40

    .line 780
    :cond_a6
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public handleUserSwitch(I)V
    .registers 6

    .line 351
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mVerboseLoggingEnabled:Z

    const-string v1, "UwbConfigStore"

    if-eqz v0, :cond_17

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user switch for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    :cond_17
    iget v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    if-ne p1, v0, :cond_2c

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "User already in foreground "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    :cond_2c
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingStoreRead:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_3d

    .line 358
    const-string v0, "User switch before store is read!"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iput p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    const/4 v0, 0x0

    .line 361
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mDeferredUserUnlockRead:Z

    .line 363
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingUnlockStoreRead:Z

    .line 366
    :cond_3d
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    iget v3, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    .line 367
    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 368
    invoke-virtual {p0, v2}, Lcom/android/server/uwb/UwbConfigStore;->saveToStore(Z)Z

    .line 371
    :cond_52
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbConfigStore;->clearInternalDataForUser()V

    .line 372
    iput p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    .line 374
    iget-object p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object p1

    iget v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    .line 375
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_6f

    .line 376
    iget p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->handleUserUnlockOrSwitch(I)V

    return-void

    .line 379
    :cond_6f
    iput-boolean v2, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingUnlockStoreRead:Z

    .line 380
    const-string p0, "Waiting for user unlock to load from store"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public handleUserUnlock(I)V
    .registers 5

    .line 272
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mVerboseLoggingEnabled:Z

    const-string v1, "UwbConfigStore"

    if-eqz v0, :cond_17

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user unlock for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    :cond_17
    iget v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mCurrentUserId:I

    if-eq p1, v0, :cond_2d

    .line 276
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ignore user unlock for non current user "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 279
    :cond_2d
    iget-boolean p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingStoreRead:Z

    if-eqz p1, :cond_3a

    .line 280
    const-string p1, "Ignore user unlock until store is read!"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 281
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mDeferredUserUnlockRead:Z

    return-void

    .line 284
    :cond_3a
    iget-boolean p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingUnlockStoreRead:Z

    if-eqz p1, :cond_41

    .line 285
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbConfigStore;->handleUserUnlockOrSwitch(I)V

    :cond_41
    return-void
.end method

.method public registerStoreData(Lcom/android/server/uwb/UwbConfigStore$StoreData;)Z
    .registers 6

    const/4 v0, 0x0

    .line 435
    const-string v1, "UwbConfigStore"

    if-nez p1, :cond_b

    .line 436
    const-string p0, "Unable to register null store data"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 439
    :cond_b
    invoke-interface {p1}, Lcom/android/server/uwb/UwbConfigStore$StoreData;->getStoreFileId()I

    move-result v2

    .line 440
    sget-object v3, Lcom/android/server/uwb/UwbConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_29

    .line 441
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid shared store file specified"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 444
    :cond_29
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore;->mStoreDataList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public saveToStore(Z)Z
    .registers 5

    .line 402
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mPendingStoreRead:Z

    const/4 v1, 0x0

    const-string v2, "UwbConfigStore"

    if-eqz v0, :cond_d

    .line 403
    const-string p0, "Cannot save to store before store is read!"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 407
    :cond_d
    :try_start_d
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbConfigStore;->write(Z)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_12
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_10} :catch_12

    const/4 p0, 0x1

    return p0

    :catch_12
    move-exception p0

    .line 409
    const-string p1, "Writing to store failed. Saved networks maybe lost!"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method public switchUserStoresAndRead(Ljava/util/List;)V
    .registers 4

    .line 689
    invoke-static {p1}, Lcom/android/x/uwb/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v0, :cond_1b

    .line 692
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 693
    invoke-direct {p0, v1}, Lcom/android/server/uwb/UwbConfigStore;->resetStoreData(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)V

    goto :goto_b

    .line 698
    :cond_1b
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->stopBufferedWriteAlarm()V

    .line 699
    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    .line 702
    iget-object p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 703
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->readFromUserStoreFiles()V

    .line 704
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide p0

    sub-long/2addr p0, v0

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reading from user stores completed in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " ms."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbConfigStore"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public write(Z)V
    .registers 7

    .line 544
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mSharedStores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 545
    invoke-direct {p0, v2}, Lcom/android/server/uwb/UwbConfigStore;->hasNewDataToSerialize(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 546
    invoke-direct {p0, v2}, Lcom/android/server/uwb/UwbConfigStore;->serializeData(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)[B

    move-result-object v1

    .line 547
    invoke-virtual {v2, v1}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->storeRawDataToWrite([B)V

    move v1, v3

    goto :goto_7

    .line 552
    :cond_23
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v0, :cond_46

    .line 553
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbConfigStore$StoreFile;

    .line 554
    invoke-direct {p0, v2}, Lcom/android/server/uwb/UwbConfigStore;->hasNewDataToSerialize(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 555
    invoke-direct {p0, v2}, Lcom/android/server/uwb/UwbConfigStore;->serializeData(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)[B

    move-result-object v1

    .line 556
    invoke-virtual {v2, v1}, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->storeRawDataToWrite([B)V

    move v1, v3

    goto :goto_2b

    :cond_46
    if-eqz v1, :cond_52

    if-eqz p1, :cond_4e

    .line 566
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->writeBufferedData()V

    return-void

    .line 568
    :cond_4e
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->startBufferedWriteAlarm()V

    return-void

    :cond_52
    if-eqz p1, :cond_5b

    .line 570
    iget-boolean p1, p0, Lcom/android/server/uwb/UwbConfigStore;->mBufferedWritePending:Z

    if-eqz p1, :cond_5b

    .line 573
    invoke-direct {p0}, Lcom/android/server/uwb/UwbConfigStore;->writeBufferedData()V

    :cond_5b
    return-void
.end method
