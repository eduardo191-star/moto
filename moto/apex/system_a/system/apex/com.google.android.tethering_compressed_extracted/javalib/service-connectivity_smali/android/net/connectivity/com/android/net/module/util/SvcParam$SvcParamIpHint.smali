.class abstract Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;
.super Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SvcParamIpHint"
.end annotation


# instance fields
.field private final mValue:Ljava/util/List;


# direct methods
.method private constructor <init>(ILjava/nio/ByteBuffer;I)V
    .registers 4

    .line 206
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;-><init>(I)V

    .line 208
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p1

    .line 209
    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParamUtils;->sliceAndAdvance(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 210
    invoke-static {p1, p3}, Landroid/net/connectivity/com/android/net/module/util/SvcParamUtils;->toInetAddressList(Ljava/nio/ByteBuffer;I)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;->mValue:Ljava/util/List;

    .line 211
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1c

    return-void

    .line 212
    :cond_1c
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->-$$Nest$smtoKeyName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " value must be non-empty"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic constructor <init>(ILjava/nio/ByteBuffer;ILandroid/net/connectivity/com/android/net/module/util/SvcParam-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;-><init>(ILjava/nio/ByteBuffer;I)V

    return-void
.end method


# virtual methods
.method getValue()Ljava/util/List;
    .registers 1

    .line 218
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;->mValue:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 223
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, ","

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;->mValue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 225
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_d

    .line 227
    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->-$$Nest$smtoKeyName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
