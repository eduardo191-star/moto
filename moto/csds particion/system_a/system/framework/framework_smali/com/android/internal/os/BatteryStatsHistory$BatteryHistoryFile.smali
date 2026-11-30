.class Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
.super Ljava/lang/Object;
.source "BatteryStatsHistory.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/os/BatteryStatsHistory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BatteryHistoryFile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;",
        ">;"
    }
.end annotation


# instance fields
.field public final blacklist atomicFile:Landroid/util/AtomicFile;

.field public final blacklist monotonicTimeMs:J


# direct methods
.method private constructor blacklist <init>(Ljava/io/File;J)V
    .registers 8
    .param p1, "directory"    # Ljava/io/File;
    .param p2, "monotonicTimeMs"    # J

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput-wide p2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    .line 223
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".bh"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    .line 224
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/io/File;JLcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;-><init>(Ljava/io/File;J)V

    return-void
.end method


# virtual methods
.method public blacklist compareTo(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;)I
    .registers 6
    .param p1, "o"    # Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    .line 228
    iget-wide v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    iget-wide v2, p1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    return v0
.end method

.method public bridge synthetic whitelist test-api compareTo(Ljava/lang/Object;)I
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 217
    check-cast p1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    invoke-virtual {p0, p1}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->compareTo(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;)I

    move-result p1

    return p1
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "o"    # Ljava/lang/Object;

    .line 233
    iget-wide v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    move-object v2, p1

    check-cast v2, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    iget-wide v2, v2, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 238
    iget-wide v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 243
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v0}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
