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

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/connectivity/com/android/net/module/util/SvcParam<",
        "[B>;"
    }
.end annotation


# instance fields
.field final blacklist mValue:[B


# direct methods
.method constructor blacklist <init>(ILjava/nio/ByteBuffer;)V
    .registers 5
    .param p1, "key"    # I
    .param p2, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/BufferUnderflowException;,
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
        }
    .end annotation

    .line 299
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;-><init>(I)V

    .line 301
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    .line 302
    .local v0, "len":I
    new-array v1, v0, [B

    iput-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    .line 303
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    invoke-virtual {p2, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 304
    return-void
.end method


# virtual methods
.method bridge synthetic blacklist getValue()Ljava/lang/Object;
    .registers 2

    .line 294
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->getValue()[B

    move-result-object v0

    return-object v0
.end method

.method blacklist getValue()[B
    .registers 2

    .line 309
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    .local v0, "out":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->getKey()I

    move-result v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->-$$Nest$smtoKeyName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    if-eqz v1, :cond_27

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    array-length v1, v1

    if-lez v1, :cond_27

    .line 317
    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;->mValue:[B

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
