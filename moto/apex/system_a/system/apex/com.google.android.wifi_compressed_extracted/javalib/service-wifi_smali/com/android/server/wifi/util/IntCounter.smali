.class public Lcom/android/server/wifi/util/IntCounter;
.super Landroid/util/SparseIntArray;
.source "IntCounter.java"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final keyLowerBound:I

.field public final keyUpperBound:I


# direct methods
.method public static synthetic $r8$lambda$jOqFf1HyVMD1p0x5YZv_POZgOjA(II)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;
    .registers 3

    .line 146
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;-><init>()V

    .line 147
    iput p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->key:I

    .line 148
    iput p1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->count:I

    return-object v0
.end method

.method public constructor <init>()V
    .registers 3

    const/high16 v0, -0x80000000

    const v1, 0x7fffffff

    .line 59
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/util/IntCounter;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 66
    invoke-direct {p0}, Landroid/util/SparseIntArray;-><init>()V

    .line 67
    iput p1, p0, Lcom/android/server/wifi/util/IntCounter;->keyLowerBound:I

    .line 68
    iput p2, p0, Lcom/android/server/wifi/util/IntCounter;->keyUpperBound:I

    return-void
.end method


# virtual methods
.method public add(II)V
    .registers 5

    .line 82
    iget v0, p0, Lcom/android/server/wifi/util/IntCounter;->keyLowerBound:I

    iget v1, p0, Lcom/android/server/wifi/util/IntCounter;->keyUpperBound:I

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 83
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    add-int/2addr v0, p2

    .line 84
    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public increment(I)V
    .registers 3

    const/4 v0, 0x1

    .line 75
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/IntCounter;->add(II)V

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 92
    new-instance v0, Lcom/android/server/wifi/util/IntCounter$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/IntCounter$1;-><init>(Lcom/android/server/wifi/util/IntCounter;)V

    return-object v0
.end method

.method public toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;
    .registers 3

    .line 145
    new-instance v0, Lcom/android/server/wifi/util/IntCounter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/util/IntCounter$$ExternalSyntheticLambda0;-><init>()V

    const-class v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/util/IntCounter;->toProto(Ljava/lang/Class;Lcom/android/server/wifi/util/IntCounter$ProtobufConverter;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    return-object p0
.end method

.method public toProto(Ljava/lang/Class;Lcom/android/server/wifi/util/IntCounter$ProtobufConverter;)[Ljava/lang/Object;
    .registers 6

    .line 132
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 134
    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntCounter;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/util/IntCounter$KeyCount;

    .line 135
    iget v2, v1, Lcom/android/server/wifi/util/IntCounter$KeyCount;->key:I

    iget v1, v1, Lcom/android/server/wifi/util/IntCounter$KeyCount;->count:I

    invoke-interface {p2, v2, v1}, Lcom/android/server/wifi/util/IntCounter$ProtobufConverter;->convert(II)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_28
    return-object p1
.end method
