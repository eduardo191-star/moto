.class Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;
.super Ljava/lang/Object;
.source "MemoryStoreImpl.java"

# interfaces
.implements Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;


# instance fields
.field private final mBlobListener:Lcom/android/server/wifi/WifiScoreCard$BlobListener;

.field private final mL2Key:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/android/server/wifi/WifiScoreCard$BlobListener;)V
    .registers 3

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;->mL2Key:Ljava/lang/String;

    .line 97
    iput-object p2, p0, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;->mBlobListener:Lcom/android/server/wifi/WifiScoreCard$BlobListener;

    return-void
.end method


# virtual methods
.method public onBlobRetrieved(Lcom/android/wifi/x/android/net/ipmemorystore/Status;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;)V
    .registers 5

    .line 102
    iget-object p3, p0, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;->mL2Key:Ljava/lang/String;

    invoke-static {p3, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_38

    .line 105
    invoke-virtual {p1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;->isSuccess()Z

    move-result p2

    const-string p3, "WifiMemoryStoreImpl"

    if-eqz p2, :cond_26

    if-nez p4, :cond_1e

    .line 107
    const-string p1, "Blob is null"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;->mBlobListener:Lcom/android/server/wifi/WifiScoreCard$BlobListener;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$BlobListener;->onBlobRetrieved([B)V

    return-void

    .line 111
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;->mBlobListener:Lcom/android/server/wifi/WifiScoreCard$BlobListener;

    iget-object p1, p4, Lcom/android/wifi/x/android/net/ipmemorystore/Blob;->data:[B

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$BlobListener;->onBlobRetrieved([B)V

    return-void

    .line 113
    :cond_26
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "android.net.ipmemorystore.Status "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 103
    :cond_38
    const-string p0, "l2Key does not match request"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
