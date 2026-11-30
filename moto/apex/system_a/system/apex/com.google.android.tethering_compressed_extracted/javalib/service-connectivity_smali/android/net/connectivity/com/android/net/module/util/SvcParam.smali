.class public abstract Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.super Ljava/lang/Object;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamMandatory;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;,
        Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;
    }
.end annotation


# instance fields
.field private final mKey:I


# direct methods
.method static bridge synthetic -$$Nest$smtoKeyName(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->toKeyName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(I)V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->mKey:I

    return-void
.end method

.method static parseSvcParam(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .registers 3

    .line 62
    :try_start_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    packed-switch v0, :pswitch_data_4c

    .line 72
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;

    invoke-direct {v1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;-><init>(ILjava/nio/ByteBuffer;)V

    return-object v1

    .line 71
    :pswitch_11
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 70
    :pswitch_17
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 69
    :pswitch_1d
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 68
    :pswitch_23
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 67
    :pswitch_29
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 66
    :pswitch_2f
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 65
    :pswitch_35
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;-><init>(Ljava/nio/ByteBuffer;)V

    return-object v0

    .line 64
    :pswitch_3b
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamMandatory;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamMandatory;-><init>(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/SvcParam-IA;)V
    :try_end_41
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_41} :catch_42

    return-object v0

    :catch_42
    move-exception p0

    .line 75
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string v1, "Malformed packet"

    invoke-direct {v0, v1, p0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    nop

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_35
        :pswitch_2f
        :pswitch_29
        :pswitch_23
        :pswitch_1d
        :pswitch_17
        :pswitch_11
    .end packed-switch
.end method

.method private static toKeyName(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_2a

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "key"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 333
    :pswitch_12
    const-string p0, "dohpath"

    return-object p0

    .line 332
    :pswitch_15
    const-string p0, "ipv6hint"

    return-object p0

    .line 331
    :pswitch_18
    const-string p0, "ech"

    return-object p0

    .line 330
    :pswitch_1b
    const-string p0, "ipv4hint"

    return-object p0

    .line 329
    :pswitch_1e
    const-string p0, "port"

    return-object p0

    .line 328
    :pswitch_21
    const-string p0, "no-default-alpn"

    return-object p0

    .line 327
    :pswitch_24
    const-string p0, "alpn"

    return-object p0

    .line 326
    :pswitch_27
    const-string p0, "mandatory"

    return-object p0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
    .end packed-switch
.end method


# virtual methods
.method getKey()I
    .registers 1

    .line 55
    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->mKey:I

    return p0
.end method
