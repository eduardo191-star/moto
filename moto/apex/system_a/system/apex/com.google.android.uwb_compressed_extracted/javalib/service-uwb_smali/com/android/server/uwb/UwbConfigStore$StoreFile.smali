.class public Lcom/android/server/uwb/UwbConfigStore$StoreFile;
.super Ljava/lang/Object;
.source "UwbConfigStore.java"


# instance fields
.field private final mAtomicFile:Landroid/util/AtomicFile;

.field private final mFileId:I

.field private final mFileName:Ljava/lang/String;

.field private mWriteData:[B


# direct methods
.method static bridge synthetic -$$Nest$fgetmFileId(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mFileId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFileName(Lcom/android/server/uwb/UwbConfigStore$StoreFile;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mFileName:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>(Ljava/io/File;I)V
    .registers 4

    .line 809
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 810
    new-instance v0, Landroid/util/AtomicFile;

    invoke-direct {v0, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    .line 811
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mFileName:Ljava/lang/String;

    .line 812
    iput p2, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mFileId:I

    return-void
.end method


# virtual methods
.method public getFileId()I
    .registers 1

    .line 821
    iget p0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mFileId:I

    return p0
.end method

.method public readRawData()[B
    .registers 1

    .line 833
    :try_start_0
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {p0}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public storeRawDataToWrite([B)V
    .registers 2

    .line 848
    iput-object p1, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mWriteData:[B

    return-void
.end method

.method public writeBufferedRawData()V
    .registers 5

    .line 858
    iget-object v0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mWriteData:[B

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 862
    :try_start_6
    iget-object v1, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_c} :catch_1b

    .line 863
    :try_start_c
    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mWriteData:[B

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 864
    iget-object v2, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v2, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_16} :catch_19

    .line 872
    iput-object v0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mWriteData:[B

    return-void

    :catch_19
    move-exception v0

    goto :goto_1f

    :catch_1b
    move-exception v1

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    :goto_1f
    if-eqz v1, :cond_26

    .line 867
    iget-object p0, p0, Lcom/android/server/uwb/UwbConfigStore$StoreFile;->mAtomicFile:Landroid/util/AtomicFile;

    invoke-virtual {p0, v1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 869
    :cond_26
    throw v0
.end method
