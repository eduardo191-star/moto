.class public Lcom/android/server/wifi/WifiConfigStore;
.super Ljava/lang/Object;
.source "WifiConfigStore.java"


# static fields
.field public static final BUFFERED_WRITE_ALARM_TAG:Ljava/lang/String; = "WriteBufferAlarm"

.field private static final STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mSharedStores:Ljava/util/List;

.field private final mStoreDataList:Ljava/util/List;

.field private mUserStores:Ljava/util/List;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method public static synthetic $r8$lambda$3Pjf-HrcHwhTPwj3vPHqGwNkbr4(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z
    .registers 1

    .line 386
    invoke-interface {p0}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6L0vXhEQHunSEckJHscE_Pz3xd8([Ljava/lang/String;Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z
    .registers 3

    .line 715
    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getSectionsToParse()Ljava/util/Set;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$9d-6u78ZJgNdlBmEQqY2jAUEMTQ(Ljava/io/PrintWriter;Lcom/android/server/wifi/WifiConfigStore$StoreFile;)V
    .registers 4

    .line 773
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->-$$Nest$fgetmFileName(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ", File Id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->-$$Nest$fgetmFileId(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ", Credentials encrypted: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 776
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getEncryptionUtil()Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    move-result-object p1

    if-eqz p1, :cond_39

    const/4 p1, 0x1

    goto :goto_3a

    :cond_39
    const/4 p1, 0x0

    :goto_3a
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 775
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$b-Q2U6AMh6qulb57kA-lYVs-zFo(Lcom/android/server/wifi/WifiConfigStore$StoreFile;Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z
    .registers 2

    .line 376
    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getStoreFileId()I

    move-result p1

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getFileId()I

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

    .line 189
    new-instance v0, Lcom/android/server/wifi/WifiConfigStore$1;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigStore$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Ljava/util/List;)V
    .registers 5

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 217
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mVerboseLoggingEnabled:Z

    .line 236
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    .line 237
    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 238
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mStoreDataList:Ljava/util/List;

    .line 241
    iput-object p3, p0, Lcom/android/server/wifi/WifiConfigStore;->mSharedStores:Ljava/util/List;

    const/4 p1, 0x0

    .line 244
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    return-void
.end method

.method private static createFile(Ljava/io/File;ILandroid/os/UserHandle;Z)Lcom/android/server/wifi/WifiConfigStore$StoreFile;
    .registers 7

    .line 294
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_21

    .line 295
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v0

    if-nez v0, :cond_21

    .line 296
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Could not create store directory "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigStore"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 300
    :cond_21
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/android/server/wifi/WifiConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p3, :cond_39

    .line 303
    new-instance v1, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;-><init>(Ljava/lang/String;)V

    .line 305
    :cond_39
    new-instance p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;-><init>(Ljava/io/File;ILandroid/os/UserHandle;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-object p0
.end method

.method private static createFiles(Ljava/io/File;Ljava/util/List;Landroid/os/UserHandle;Z)Ljava/util/List;
    .registers 6

    .line 310
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 311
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

    .line 313
    invoke-static {p0, v1, p2, p3}, Lcom/android/server/wifi/WifiConfigStore;->createFile(Ljava/io/File;ILandroid/os/UserHandle;Z)Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    move-result-object v1

    if-nez v1, :cond_21

    const/4 p0, 0x0

    return-object p0

    .line 317
    :cond_21
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_25
    return-object v0
.end method

.method public static createSharedFiles(Z)Ljava/util/List;
    .registers 4

    .line 330
    invoke-static {}, Landroid/net/wifi/util/Environment;->getWifiSharedDirectory()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 331
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 329
    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiConfigStore;->createFiles(Ljava/io/File;Ljava/util/List;Landroid/os/UserHandle;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static createUserFiles(IZ)Ljava/util/List;
    .registers 6

    .line 347
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 348
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    .line 349
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 356
    invoke-static {p0}, Landroid/net/wifi/util/Environment;->getWifiUserDirectory(I)Ljava/io/File;

    move-result-object p0

    .line 355
    invoke-static {p0, v1, v0, p1}, Lcom/android/server/wifi/WifiConfigStore;->createFiles(Ljava/io/File;Ljava/util/List;Landroid/os/UserHandle;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private deserializeData([BLcom/android/server/wifi/WifiConfigStore$StoreFile;)V
    .registers 14

    .line 689
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/util/List;

    move-result-object v0

    if-nez p1, :cond_f

    const/4 p1, -0x1

    .line 692
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getEncryptionUtil()Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    move-result-object p2

    .line 691
    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/WifiConfigStore;->indicateNoDataForStoreDatas(Ljava/util/Collection;ILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void

    .line 695
    :cond_f
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 696
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 697
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v1, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 700
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result p1

    add-int/lit8 v7, p1, 0x1

    .line 701
    const-string v1, "WifiConfigStoreData"

    invoke-static {v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->gotoDocumentStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 703
    invoke-static {v2}, Lcom/android/server/wifi/WifiConfigStore;->parseVersionFromXml(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v4

    const/4 v8, 0x2

    if-ne v4, v8, :cond_36

    .line 706
    invoke-static {v2, v7}, Lcom/android/server/wifi/WifiConfigStore;->parseAndDiscardIntegrityDataFromXml(Lorg/xmlpull/v1/XmlPullParser;I)V

    :cond_36
    const/4 v1, 0x1

    .line 709
    new-array v9, v1, [Ljava/lang/String;

    .line 710
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 711
    :goto_3e
    invoke-static {v2, v9, v7}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 714
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v3, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda5;

    invoke-direct {v3, v9}, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda5;-><init>([Ljava/lang/String;)V

    .line 715
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 716
    invoke-interface {v1}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v1

    const/4 v3, 0x0

    .line 717
    invoke-virtual {v1, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiConfigStore$StoreData;

    const/4 v3, 0x0

    if-nez v1, :cond_7d

    .line 719
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Unknown store data: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v9, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ". List of store data: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "WifiConfigStore"

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3e

    :cond_7d
    move v5, v3

    add-int/lit8 v3, p1, 0x2

    move v6, v5

    .line 724
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getEncryptionUtil()Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    move-result-object v5

    aget-object v6, v9, v6

    .line 723
    invoke-interface/range {v1 .. v6}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->deserializeDataForSection(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;)V

    .line 725
    invoke-interface {v10, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 729
    :cond_8e
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 730
    invoke-interface {p1, v10}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 731
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getEncryptionUtil()Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    move-result-object p2

    invoke-direct {p0, p1, v4, p2}, Lcom/android/server/wifi/WifiConfigStore;->indicateNoDataForStoreDatas(Ljava/util/Collection;ILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void
.end method

.method private static getMigrationStoreFileId(I)Ljava/lang/Integer;
    .registers 2

    if-eqz p0, :cond_1c

    const/4 v0, 0x1

    if-eq p0, v0, :cond_17

    const/4 v0, 0x2

    if-eq p0, v0, :cond_12

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 516
    :cond_d
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 514
    :cond_12
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 512
    :cond_17
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1c
    const/4 p0, 0x0

    .line 510
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private hasNewDataToSerialize(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Z
    .registers 2

    .line 385
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p0

    .line 386
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private indicateNoDataForStoreDatas(Ljava/util/Collection;ILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 6

    .line 668
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiConfigStore$StoreData;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 669
    invoke-interface {p1, v0, v1, p2, p3}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    goto :goto_4

    :cond_16
    return-void
.end method

.method private static parseAndDiscardIntegrityDataFromXml(Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 3

    .line 759
    const-string v0, "Integrity"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)V

    add-int/lit8 p1, p1, 0x1

    .line 760
    invoke-static {p0, p1}, Lcom/android/server/wifi/util/XmlUtil$EncryptedDataXmlUtil;->parseFromXml(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/util/EncryptedData;

    return-void
.end method

.method private static parseVersionFromXml(Lorg/xmlpull/v1/XmlPullParser;)I
    .registers 4

    .line 743
    const-string v0, "Version"

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/XmlUtil;->readNextValueWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-lt p0, v0, :cond_13

    const/4 v0, 0x3

    if-gt p0, v0, :cond_13

    return p0

    .line 746
    :cond_13
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid version of data: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readAtomicFileFully(Ljava/io/InputStream;)[B
    .registers 6

    .line 484
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v0

    .line 485
    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    .line 487
    :cond_8
    :goto_8
    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {p0, v0, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_25

    if-gtz v3, :cond_14

    .line 500
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0

    :cond_14
    add-int/2addr v2, v3

    .line 492
    :try_start_15
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v3

    .line 493
    array-length v4, v0

    sub-int/2addr v4, v2

    if-le v3, v4, :cond_8

    add-int/2addr v3, v2

    .line 494
    new-array v3, v3, [B

    .line 495
    invoke-static {v0, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_25

    move-object v0, v3

    goto :goto_8

    :catchall_25
    move-exception v0

    .line 500
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 501
    throw v0
.end method

.method private static readDataFromMigrationSharedStoreFile(I)[B
    .registers 2

    .line 524
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigStore;->getMigrationStoreFileId(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return-object v0

    .line 527
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/WifiMigration;->convertAndRetrieveSharedConfigStoreFile(I)Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_13

    return-object v0

    .line 529
    :cond_13
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigStore;->readAtomicFileFully(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0
.end method

.method private static readDataFromMigrationUserStoreFile(ILandroid/os/UserHandle;)[B
    .registers 3

    .line 534
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigStore;->getMigrationStoreFileId(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return-object v0

    .line 538
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 537
    invoke-static {p0, p1}, Landroid/net/wifi/WifiMigration;->convertAndRetrieveUserConfigStoreFile(ILandroid/os/UserHandle;)Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_13

    return-object v0

    .line 540
    :cond_13
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigStore;->readAtomicFileFully(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0
.end method

.method private readFromSharedStoreFiles()V
    .registers 6

    .line 549
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mSharedStores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 551
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getFileId()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/WifiConfigStore;->readDataFromMigrationSharedStoreFile(I)[B

    move-result-object v2

    if-nez v2, :cond_21

    .line 554
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->readRawData()[B

    move-result-object v2

    goto :goto_4d

    .line 556
    :cond_21
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Read data out of shared migration store file: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 557
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 556
    const-string v4, "WifiConfigStore"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->storeRawDataToWrite([B)V

    .line 561
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->writeBufferedRawData()V

    .line 565
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getFileId()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/wifi/WifiConfigStore;->getMigrationStoreFileId(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 564
    invoke-static {v3}, Landroid/net/wifi/WifiMigration;->removeSharedConfigStoreFile(I)V

    .line 567
    :goto_4d
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiConfigStore;->deserializeData([BLcom/android/server/wifi/WifiConfigStore$StoreFile;)V

    goto :goto_6

    :cond_51
    return-void
.end method

.method private readFromUserStoreFiles()V
    .registers 6

    .line 577
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 579
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getFileId()I

    move-result v2

    invoke-static {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->-$$Nest$fgetmUserHandle(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Landroid/os/UserHandle;

    move-result-object v3

    .line 578
    invoke-static {v2, v3}, Lcom/android/server/wifi/WifiConfigStore;->readDataFromMigrationUserStoreFile(ILandroid/os/UserHandle;)[B

    move-result-object v2

    if-nez v2, :cond_25

    .line 582
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->readRawData()[B

    move-result-object v2

    goto :goto_55

    .line 584
    :cond_25
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Read data out of user migration store file: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 585
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 584
    const-string v4, "WifiConfigStore"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->storeRawDataToWrite([B)V

    .line 589
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->writeBufferedRawData()V

    .line 593
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getFileId()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/wifi/WifiConfigStore;->getMigrationStoreFileId(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->-$$Nest$fgetmUserHandle(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Landroid/os/UserHandle;

    move-result-object v4

    .line 592
    invoke-static {v3, v4}, Landroid/net/wifi/WifiMigration;->removeUserConfigStoreFile(ILandroid/os/UserHandle;)V

    .line 596
    :goto_55
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiConfigStore;->deserializeData([BLcom/android/server/wifi/WifiConfigStore$StoreFile;)V

    goto :goto_6

    :cond_59
    return-void
.end method

.method private resetStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)V
    .registers 2

    .line 659
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiConfigStore$StoreData;

    .line 660
    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->resetData()V

    goto :goto_8

    :cond_18
    return-void
.end method

.method private retrieveStoreDataListForStoreFile(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/util/List;
    .registers 3

    .line 374
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore;->mStoreDataList:Ljava/util/List;

    .line 375
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)V

    .line 376
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 377
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private serializeData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)[B
    .registers 8

    .line 434
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigStore;->retrieveStoreDataListForStoreFile(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/util/List;

    move-result-object p0

    .line 436
    new-instance v0, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/internal/util/FastXmlSerializer;-><init>()V

    .line 437
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 438
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 441
    const-string v2, "WifiConfigStoreData"

    invoke-static {v0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    const/4 v3, 0x3

    .line 443
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "Version"

    invoke-static {v0, v4, v3}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 444
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiConfigStore$StoreData;

    .line 445
    invoke-interface {v3}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getName()Ljava/lang/String;

    move-result-object v4

    .line 446
    invoke-static {v0, v4}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 447
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->getEncryptionUtil()Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    move-result-object v5

    invoke-interface {v3, v0, v5}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    .line 448
    invoke-static {v0, v4}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_2a

    .line 450
    :cond_48
    invoke-static {v0, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeDocumentEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 451
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private writeBufferedData()V
    .registers 5

    .line 459
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 460
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore;->mSharedStores:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 461
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->writeBufferedRawData()V

    goto :goto_c

    .line 463
    :cond_1c
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v2, :cond_34

    .line 464
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 465
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->writeBufferedRawData()V

    goto :goto_24

    .line 468
    :cond_34
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 470
    :try_start_3b
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v2, v3}, Ljava/lang/Math;->toIntExact(J)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiMetrics;->noteWifiConfigStoreWriteDuration(I)V
    :try_end_44
    .catch Ljava/lang/ArithmeticException; {:try_start_3b .. :try_end_44} :catch_44

    .line 474
    :catch_44
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Writing to stores completed in "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiConfigStore"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 767
    const-string p1, "Dump of WifiConfigStore"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 768
    const-string p1, "WifiConfigStore - Store File Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 769
    new-array p1, p1, [Ljava/util/List;

    const/4 p3, 0x0

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mSharedStores:Ljava/util/List;

    aput-object v0, p1, p3

    const/4 p3, 0x1

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    aput-object v0, p1, p3

    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda2;

    invoke-direct {p3}, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda2;-><init>()V

    .line 770
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda3;

    invoke-direct {p3}, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda3;-><init>()V

    .line 771
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda4;

    invoke-direct {p3, p2}, Lcom/android/server/wifi/WifiConfigStore$$ExternalSyntheticLambda4;-><init>(Ljava/io/PrintWriter;)V

    .line 772
    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 778
    const-string p1, "WifiConfigStore - Store Data Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 779
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore;->mStoreDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiConfigStore$StoreData;

    .line 780
    const-string p3, "StoreData =>"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 781
    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 782
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Name: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 783
    const-string p3, ", "

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 784
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File Id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getStoreFileId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 785
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 786
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "File Name: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/android/server/wifi/WifiConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getStoreFileId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_40

    .line 788
    :cond_a6
    const-string p0, "WifiConfigStore - Store Data End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 366
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public read()V
    .registers 5

    .line 607
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mSharedStores:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 608
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigStore;->resetStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)V

    goto :goto_6

    .line 610
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v0, :cond_2e

    .line 611
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 612
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigStore;->resetStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)V

    goto :goto_1e

    .line 615
    :cond_2e
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 616
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigStore;->readFromSharedStoreFiles()V

    .line 617
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v2, :cond_3e

    .line 618
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigStore;->readFromUserStoreFiles()V

    .line 620
    :cond_3e
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 622
    :try_start_45
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v2, v3}, Ljava/lang/Math;->toIntExact(J)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiMetrics;->noteWifiConfigStoreReadDuration(I)V
    :try_end_4e
    .catch Ljava/lang/ArithmeticException; {:try_start_45 .. :try_end_4e} :catch_4e

    .line 626
    :catch_4e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Reading from all stores completed in "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiConfigStore"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z
    .registers 6

    const/4 v0, 0x0

    .line 267
    const-string v1, "WifiConfigStore"

    if-nez p1, :cond_b

    .line 268
    const-string p0, "Unable to register null store data"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 271
    :cond_b
    invoke-interface {p1}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getStoreFileId()I

    move-result v2

    .line 272
    sget-object v3, Lcom/android/server/wifi/WifiConfigStore;->STORE_ID_TO_FILE_NAME:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_29

    .line 273
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid shared store file specified"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 276
    :cond_29
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore;->mStoreDataList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public setUserStores(Ljava/util/List;)V
    .registers 2

    .line 254
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    return-void
.end method

.method public switchUserStoresAndRead(Ljava/util/List;)V
    .registers 6

    .line 637
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v0, :cond_1b

    .line 640
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 641
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigStore;->resetStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)V

    goto :goto_b

    .line 645
    :cond_1b
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    .line 648
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 649
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigStore;->readFromUserStoreFiles()V

    .line 650
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigStore;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 651
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v2, v3}, Ljava/lang/Math;->toIntExact(J)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->noteWifiConfigStoreReadDuration(I)V

    .line 652
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Reading from user stores completed in "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " ms."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigStore"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public write()V
    .registers 6

    .line 399
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mSharedStores:Ljava/util/List;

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

    check-cast v2, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 400
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConfigStore;->hasNewDataToSerialize(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 401
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConfigStore;->serializeData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)[B

    move-result-object v1

    .line 402
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->storeRawDataToWrite([B)V

    move v1, v3

    goto :goto_7

    .line 406
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore;->mUserStores:Ljava/util/List;

    if-eqz v0, :cond_46

    .line 407
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiConfigStore$StoreFile;

    .line 408
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConfigStore;->hasNewDataToSerialize(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 409
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConfigStore;->serializeData(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)[B

    move-result-object v1

    .line 410
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->storeRawDataToWrite([B)V

    move v1, v3

    goto :goto_2b

    :cond_46
    if-eqz v1, :cond_4b

    .line 416
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigStore;->writeBufferedData()V

    :cond_4b
    return-void
.end method
