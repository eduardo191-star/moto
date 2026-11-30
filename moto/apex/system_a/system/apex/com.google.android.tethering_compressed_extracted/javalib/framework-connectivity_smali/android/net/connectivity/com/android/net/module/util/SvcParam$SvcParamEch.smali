.class Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;
.super Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SvcParamEch"
.end annotation


# direct methods
.method constructor blacklist <init>(Ljava/nio/ByteBuffer;)V
    .registers 3
    .param p1, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/BufferUnderflowException;,
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
        }
    .end annotation

    .line 255
    const/4 v0, 0x5

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;-><init>(ILjava/nio/ByteBuffer;)V

    .line 256
    return-void
.end method


# virtual methods
.method bridge synthetic blacklist getValue()Ljava/lang/Object;
    .registers 2

    .line 253
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;->getValue()[B

    move-result-object v0

    return-object v0
.end method

.method blacklist getValue()[B
    .registers 2

    .line 261
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;->mValue:[B

    return-object v0
.end method
