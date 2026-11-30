.class public final Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final TYPE_PRINT_NAMES:Ljava/util/List;


# instance fields
.field public mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

.field public final mTime:J

.field public final mType:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const-string v0, "START"

    .line 2
    .line 3
    const-string v1, "END"

    .line 4
    .line 5
    const-string v2, "GROUP_BORDER"

    .line 6
    .line 7
    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->TYPE_PRINT_NAMES:Ljava/util/List;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(IJ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 5
    .line 6
    iput p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 6

    .line 1
    check-cast p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_a
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 12
    .line 13
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 14
    .line 15
    cmp-long v0, v0, v2

    .line 16
    .line 17
    if-nez v0, :cond_29

    .line 18
    .line 19
    iget v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 20
    .line 21
    iget v1, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 22
    .line 23
    if-eq v0, v1, :cond_1a

    .line 24
    .line 25
    sub-int/2addr v0, v1

    .line 26
    return v0

    .line 27
    :cond_1a
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 28
    .line 29
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    iget-object p1, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 33
    .line 34
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->compareTo(Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;)I

    .line 38
    .line 39
    .line 40
    move-result p0

    .line 41
    return p0

    .line 42
    :cond_29
    if-gez v0, :cond_2d

    .line 43
    .line 44
    const/4 p0, -0x1

    .line 45
    return p0

    .line 46
    :cond_2d
    const/4 p0, 0x1

    .line 47
    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Timestamp{type="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sget-object v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->TYPE_PRINT_NAMES:Ljava/util/List;

    .line 9
    .line 10
    iget v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 11
    .line 12
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v1, ", time="

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    iget-wide v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 27
    .line 28
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    const-string v1, ", parentData="

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 37
    .line 38
    if-nez p0, :cond_29

    .line 39
    .line 40
    const-string p0, "null"

    .line 41
    .line 42
    :cond_29
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string p0, "}"

    .line 46
    .line 47
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0
.end method
