.class Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamNoDefaultAlpn;
.super Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SvcParamNoDefaultAlpn"
.end annotation


# direct methods
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 3

    const/4 v0, 0x2

    .line 153
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;-><init>(I)V

    .line 155
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    if-nez p0, :cond_b

    return-void

    .line 157
    :cond_b
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    const-string p1, "no-default-alpn value must be empty"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 168
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->getKey()I

    move-result p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/SvcParam;->-$$Nest$smtoKeyName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
