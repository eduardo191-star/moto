.class public Lcom/android/server/wifi/WifiConfigStore$StoreFile;
.super Ljava/lang/Object;
.source "WifiConfigStore.java"


# instance fields
.field private final mAtomicFile:Landroid/util/AtomicFile;

.field private final mEncryptionUtil:Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

.field private final mFileId:I

.field private final mFileName:Ljava/lang/String;

.field private final mUserHandle:Landroid/os/UserHandle;

.field private mWriteData:[B


# direct methods
.method static bridge synthetic -$$Nest$fgetmFileId(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mFileId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFileName(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mFileName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserHandle(Lcom/android/server/wifi/WifiConfigStore$StoreFile;)Landroid/os/UserHandle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mUserHandle:Landroid/os/UserHandle;

    return-object p0
.end method

.method public constructor <init>(Ljava/io/File;ILandroid/os/UserHandle;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 6

    .line 830
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 831
    new-instance v0, Landroid/util/AtomicFile;

    invoke-direct {v0, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    .line 832
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mFileName:Ljava/lang/String;

    .line 833
    iput p2, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mFileId:I

    .line 834
    iput-object p3, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mUserHandle:Landroid/os/UserHandle;

    .line 835
    iput-object p4, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mEncryptionUtil:Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    return-void
.end method


# virtual methods
.method public getEncryptionUtil()Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;
    .registers 1

    .line 850
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mEncryptionUtil:Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;

    return-object p0
.end method

.method public getFileId()I
    .registers 1

    .line 843
    iget p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mFileId:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 839
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {p0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readRawData()[B
    .registers 1

    .line 864
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {p0}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object p0
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public storeRawDataToWrite([B)V
    .registers 2

    .line 879
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mWriteData:[B

    return-void
.end method

.method public writeBufferedRawData()V
    .registers 6

    .line 889
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mWriteData:[B

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 893
    :try_start_6
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_c} :catch_22
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_c} :catch_1e

    .line 894
    :try_start_c
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mFileName:Ljava/lang/String;

    const/16 v3, 0x180

    invoke-static {v2, v3}, Lcom/android/server/wifi/util/FileUtils;->chmod(Ljava/lang/String;I)I

    .line 895
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mWriteData:[B

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 896
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v2, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_1d} :catch_20
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_1d} :catch_1e

    goto :goto_2e

    :catch_1e
    move-exception v1

    goto :goto_27

    :catch_20
    move-exception v0

    goto :goto_31

    :catch_22
    move-exception v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_31

    .line 903
    :goto_27
    const-string v2, "WifiConfigStore"

    const-string v3, "Possible concurrent modify on mWriteData"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 906
    :goto_2e
    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mWriteData:[B

    return-void

    :goto_31
    if-eqz v1, :cond_38

    .line 899
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {p0, v1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 901
    :cond_38
    throw v0
.end method
