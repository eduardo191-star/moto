.class Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;
.super Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SvcParamGeneric"
.end annotation


# instance fields
.field final mValue:[B


# direct methods
.method constructor <init>(ILjava/nio/ByteBuffer;)V
    .registers 3

    .line 299
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;-><init>(I)V

    .line 301
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p1

    .line 302
    new-array p1, p1, [B

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    .line 303
    invoke-virtual {p2, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->-$$Nest$smtoKeyName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    if-eqz v1, :cond_25

    array-length v1, v1

    if-lez v1, :cond_25

    .line 317
    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
