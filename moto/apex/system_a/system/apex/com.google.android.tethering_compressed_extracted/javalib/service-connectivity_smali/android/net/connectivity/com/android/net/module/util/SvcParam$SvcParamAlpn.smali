.class Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;
.super Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SvcParamAlpn"
.end annotation


# instance fields
.field private final mValue:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 3

    const/4 v0, 0x1

    .line 124
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;-><init>(I)V

    .line 126
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    .line 127
    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParamUtils;->sliceAndAdvance(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 128
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParamUtils;->toStringList(Ljava/nio/ByteBuffer;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;->mValue:Ljava/util/List;

    .line 129
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1d

    return-void

    .line 130
    :cond_1d
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string p1, "alpn value must be non-empty"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method getValue()Ljava/util/List;
    .registers 1

    .line 136
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;->mValue:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->-$$Nest$smtoKeyName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamAlpn;->mValue:Ljava/util/List;

    invoke-static {v1, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
