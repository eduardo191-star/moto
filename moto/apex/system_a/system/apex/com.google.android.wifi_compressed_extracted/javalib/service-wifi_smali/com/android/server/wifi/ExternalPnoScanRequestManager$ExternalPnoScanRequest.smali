.class public Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;
.super Ljava/lang/Object;
.source "ExternalPnoScanRequestManager.java"


# instance fields
.field private mBinder:Landroid/os/IBinder;

.field private mCallback:Landroid/net/wifi/IPnoScanResultsCallback;

.field private mFrequencies:Ljava/util/Set;

.field private mPackageName:Ljava/lang/String;

.field private mSsidStrings:Ljava/util/Set;

.field private mUid:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmBinder(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/os/IBinder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Landroid/net/wifi/IPnoScanResultsCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mCallback:Landroid/net/wifi/IPnoScanResultsCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrequencies(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mFrequencies:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageName(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSsidStrings(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mSsidStrings:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUid(Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mUid:I

    return p0
.end method

.method public constructor <init>(ILjava/lang/String;Landroid/os/IBinder;Landroid/net/wifi/IPnoScanResultsCallback;Ljava/util/List;[I)V
    .registers 7

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    iput p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mUid:I

    .line 228
    iput-object p2, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mPackageName:Ljava/lang/String;

    .line 229
    iput-object p3, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mBinder:Landroid/os/IBinder;

    .line 230
    iput-object p4, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mCallback:Landroid/net/wifi/IPnoScanResultsCallback;

    .line 231
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mSsidStrings:Ljava/util/Set;

    .line 232
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiSsid;

    .line 233
    iget-object p3, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mSsidStrings:Ljava/util/Set;

    invoke-virtual {p2}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 235
    :cond_2c
    invoke-static {p6}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mFrequencies:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 241
    iget v1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", packageName="

    .line 242
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", binder="

    .line 243
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mBinder:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", callback="

    .line 244
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mCallback:Landroid/net/wifi/IPnoScanResultsCallback;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSsidStrings="

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    iget-object v1, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mSsidStrings:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_35
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ", "

    if-eqz v2, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 247
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_35

    .line 249
    :cond_4a
    const-string v1, " frequencies="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    iget-object p0, p0, Lcom/android/server/wifi/ExternalPnoScanRequestManager$ExternalPnoScanRequest;->mFrequencies:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_55
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 251
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_55

    .line 253
    :cond_6c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
