.class Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;
.super Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ArrayEncoder"
.end annotation


# instance fields
.field private final buffer:[B

.field private final limit:I

.field private final offset:I

.field private position:I


# direct methods
.method constructor <init>([BII)V
    .registers 7

    const/4 v0, 0x0

    .line 1142
    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;-><init>(Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$1;)V

    if-eqz p1, :cond_35

    or-int v0, p2, p3

    .line 1146
    array-length v1, p1

    add-int v2, p2, p3

    sub-int/2addr v1, v2

    or-int/2addr v0, v1

    if-ltz v0, :cond_18

    .line 1152
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;->buffer:[B

    .line 1153
    iput p2, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;->offset:I

    .line 1154
    iput p2, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    .line 1155
    iput v2, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    return-void

    .line 1147
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    array-length p1, p1

    .line 1150
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    .line 1148
    const-string p2, "Array range is invalid. Buffer.length=%d, offset=%d, length=%d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1144
    :cond_35
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "buffer"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final spaceLeft()I
    .registers 2

    .line 1473
    iget v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;->limit:I

    iget p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;->position:I

    sub-int/2addr v0, p0

    return v0
.end method
