.class Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList$1;
.super Ljava/lang/Object;
.source "BackgroundScanScheduler.java"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;)V
    .registers 2

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;)I
    .registers 3

    .line 253
    iget p0, p1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->period:I

    iget p1, p2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->period:I

    sub-int/2addr p0, p1

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 251
    check-cast p1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    check-cast p2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList$1;->compare(Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;)I

    move-result p0

    return p0
.end method
