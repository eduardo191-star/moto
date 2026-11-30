.class Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;
.super Ljava/lang/Object;
.source "ClatCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ClatdTracker"
.end annotation


# instance fields
.field public final cookie:J

.field public final ifIndex:I

.field public final iface:Ljava/lang/String;

.field public final pfx96:Ljava/net/Inet6Address;

.field public final pid:I

.field public final v4:Ljava/net/Inet4Address;

.field public final v4ifIndex:I

.field public final v4iface:Ljava/lang/String;

.field public final v6:Ljava/net/Inet6Address;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;ILjava/net/Inet4Address;Ljava/net/Inet6Address;Ljava/net/Inet6Address;IJ)V
    .registers 11

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 337
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    .line 338
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    .line 339
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    .line 340
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    .line 341
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    .line 342
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    .line 343
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    .line 344
    iput p8, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    .line 345
    iput-wide p9, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->cookie:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 350
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 351
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;

    .line 352
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    if-ne v0, v2, :cond_56

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    .line 354
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    if-ne v0, v2, :cond_56

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    .line 356
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    .line 357
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    .line 358
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    if-ne v0, v2, :cond_56

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->cookie:J

    iget-wide p0, p1, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->cookie:J

    cmp-long p0, v2, p0

    if-nez p0, :cond_56

    const/4 p0, 0x1

    return p0

    :cond_56
    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 365
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "iface: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->ifIndex:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "), v4iface: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4iface:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4ifIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "), v4: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v4:Ljava/net/Inet4Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", v6: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->v6:Ljava/net/Inet6Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", pfx96: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pfx96:Ljava/net/Inet6Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->pid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cookie: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$ClatdTracker;->cookie:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
