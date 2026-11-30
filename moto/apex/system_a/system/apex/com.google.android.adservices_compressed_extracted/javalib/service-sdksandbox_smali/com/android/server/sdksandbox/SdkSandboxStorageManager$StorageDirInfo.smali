.class public Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;
.super Ljava/lang/Object;
.source "SdkSandboxStorageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StorageDirInfo"
.end annotation


# instance fields
.field final mCeData:Ljava/lang/String;

.field final mDeData:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 820
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 821
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mCeData:Ljava/lang/String;

    .line 822
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mDeData:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 838
    :cond_4
    instance-of v1, p1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 839
    :cond_a
    check-cast p1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;

    .line 840
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mCeData:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mCeData:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mDeData:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mDeData:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getCeDataDir()Ljava/lang/String;
    .registers 1

    .line 827
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mCeData:Ljava/lang/String;

    return-object p0
.end method

.method public getDeDataDir()Ljava/lang/String;
    .registers 1

    .line 832
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mDeData:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 845
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mCeData:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageDirInfo;->mDeData:Ljava/lang/String;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
