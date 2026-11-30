.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;
.super Ljava/lang/Object;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OpenSessionKey"
.end annotation


# instance fields
.field public final packageName:Ljava/lang/String;

.field public final uid:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 548
    iput p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->uid:I

    .line 549
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->packageName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 565
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_10

    return v3

    .line 567
    :cond_10
    check-cast p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;

    .line 568
    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->uid:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->uid:I

    if-ne v1, v2, :cond_23

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->packageName:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_23

    return v0

    :cond_23
    return v3
.end method

.method public hashCode()I
    .registers 2

    .line 573
    iget v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->uid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->packageName:Ljava/lang/String;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 554
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 556
    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",package="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 557
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 559
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
