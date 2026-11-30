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

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final blacklist KEY_ALPN:I = 0x1

.field static final blacklist KEY_DOHPATH:I = 0x7

.field static final blacklist KEY_ECH:I = 0x5

.field static final blacklist KEY_IPV4HINT:I = 0x4

.field static final blacklist KEY_IPV6HINT:I = 0x6

.field static final blacklist KEY_MANDATORY:I = 0x0

.field static final blacklist KEY_NO_DEFAULT_ALPN:I = 0x2

.field static final blacklist KEY_PORT:I = 0x3

.field static final blacklist MINSVCPARAMSIZE:I = 0x4


# instance fields
.field private final blacklist mKey:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smtoKeyName(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->toKeyName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor blacklist <init>(I)V
    .registers 2
    .param p1, "key"    # I

    .line 50
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/SvcParam;, "Landroid/net/connectivity/com/android/net/module/util/SvcParam<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->mKey:I

    .line 52
    return-void
.end method

.method static blacklist parseSvcParam(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/SvcParam;
    .registers 4
    .param p0, "buf"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
        }
    .end annotation

    .line 62
    :try_start_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    .line 63
    .local v0, "key":I
    packed-switch v0, :pswitch_data_4c

    .line 72
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;

    goto :goto_3f

    .line 71
    :pswitch_e
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamDohPath;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 70
    :pswitch_14
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 69
    :pswitch_1a
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamEch;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 68
    :pswitch_20
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 67
    :pswitch_26
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamPort;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 66
    :pswitch_2c
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 65
    :pswitch_32
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;-><init>(Ljava/nio/ByteBuffer;)V

    goto :goto_42

    .line 64
    :pswitch_38
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamMandatory;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamMandatory;-><init>(Ljava/nio/ByteBuffer;Landroid/net/connectivity/com/android/net/module/util/SvcParam-IA;)V

    goto :goto_42

    .line 72
    :goto_3f
    invoke-direct {v1, v0, p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;-><init>(ILjava/nio/ByteBuffer;)V
    :try_end_42
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_42} :catch_43

    .line 63
    :goto_42
    return-object v1

    .line 74
    .end local v0    # "key":I
    :catch_43
    move-exception v0

    .line 75
    .local v0, "e":Ljava/nio/BufferUnderflowException;
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string v2, "Malformed packet"

    invoke-direct {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_38
        :pswitch_32
        :pswitch_2c
        :pswitch_26
        :pswitch_20
        :pswitch_1a
        :pswitch_14
        :pswitch_e
    .end packed-switch
.end method

.method private static blacklist toKeyName(I)Ljava/lang/String;
    .registers 3
    .param p0, "key"    # I

    .line 325
    packed-switch p0, :pswitch_data_30

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2e

    .line 333
    :pswitch_17
    const-string v0, "dohpath"

    goto :goto_2e

    .line 332
    :pswitch_1a
    const-string v0, "ipv6hint"

    goto :goto_2e

    .line 331
    :pswitch_1d
    const-string v0, "ech"

    goto :goto_2e

    .line 330
    :pswitch_20
    const-string v0, "ipv4hint"

    goto :goto_2e

    .line 329
    :pswitch_23
    const-string v0, "port"

    goto :goto_2e

    .line 328
    :pswitch_26
    const-string v0, "no-default-alpn"

    goto :goto_2e

    .line 327
    :pswitch_29
    const-string v0, "alpn"

    goto :goto_2e

    .line 326
    :pswitch_2c
    const-string v0, "mandatory"

    .line 325
    :goto_2e
    return-object v0

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
    .end packed-switch
.end method


# virtual methods
.method blacklist getKey()I
    .registers 2

    .line 55
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/SvcParam;, "Landroid/net/connectivity/com/android/net/module/util/SvcParam<TT;>;"
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->mKey:I

    return v0
.end method

.method abstract blacklist getValue()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method
