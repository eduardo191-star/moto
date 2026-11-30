.class Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;
.super Ljava/lang/Object;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ResourceTracker"
.end annotation


# instance fields
.field mCurrent:I

.field private final mMax:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    iput p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mMax:I

    const/4 p1, 0x0

    .line 348
    iput p1, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    return-void
.end method


# virtual methods
.method give()V
    .registers 3

    .line 363
    iget v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    if-gtz v0, :cond_b

    .line 364
    const-string v0, "IpSecService"

    const-string v1, "We\'ve released this resource too many times"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_b
    iget v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    return-void
.end method

.method isAvailable()Z
    .registers 2

    .line 352
    iget v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mMax:I

    if-ge v0, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method take()V
    .registers 3

    .line 356
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_d

    .line 357
    const-string v0, "IpSecService"

    const-string v1, "Too many resources allocated!"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    :cond_d
    iget v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{mCurrent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 372
    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mCurrent:I

    .line 373
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMax="

    .line 374
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->mMax:I

    .line 375
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 376
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
