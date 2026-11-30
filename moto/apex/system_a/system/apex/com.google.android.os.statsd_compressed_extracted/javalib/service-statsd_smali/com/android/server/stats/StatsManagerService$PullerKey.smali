.class Lcom/android/server/stats/StatsManagerService$PullerKey;
.super Ljava/lang/Object;
.source "StatsManagerService.java"


# instance fields
.field private final mAtomTag:I

.field private final mUid:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    iput p1, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mUid:I

    .line 158
    iput p2, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mAtomTag:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 176
    instance-of v0, p1, Lcom/android/server/stats/StatsManagerService$PullerKey;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    .line 177
    check-cast p1, Lcom/android/server/stats/StatsManagerService$PullerKey;

    .line 178
    iget v0, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mUid:I

    invoke-virtual {p1}, Lcom/android/server/stats/StatsManagerService$PullerKey;->getUid()I

    move-result v2

    if-ne v0, v2, :cond_19

    iget p0, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mAtomTag:I

    invoke-virtual {p1}, Lcom/android/server/stats/StatsManagerService$PullerKey;->getAtom()I

    move-result p1

    if-ne p0, p1, :cond_19

    const/4 p0, 0x1

    return p0

    :cond_19
    return v1
.end method

.method public getAtom()I
    .registers 1

    .line 166
    iget p0, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mAtomTag:I

    return p0
.end method

.method public getUid()I
    .registers 1

    .line 162
    iget p0, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mUid:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 171
    iget v0, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mUid:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/server/stats/StatsManagerService$PullerKey;->mAtomTag:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
