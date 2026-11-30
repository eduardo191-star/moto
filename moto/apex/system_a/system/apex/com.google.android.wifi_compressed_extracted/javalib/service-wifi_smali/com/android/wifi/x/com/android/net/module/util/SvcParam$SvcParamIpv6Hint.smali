.class Lcom/android/wifi/x/com/android/net/module/util/SvcParam$SvcParamIpv6Hint;
.super Lcom/android/wifi/x/com/android/net/module/util/SvcParam$SvcParamIpHint;
.source "SvcParam.java"


# direct methods
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 5

    const/16 v0, 0x10

    const/4 v1, 0x0

    const/4 v2, 0x6

    .line 249
    invoke-direct {p0, v2, p1, v0, v1}, Lcom/android/wifi/x/com/android/net/module/util/SvcParam$SvcParamIpHint;-><init>(ILjava/nio/ByteBuffer;ILcom/android/wifi/x/com/android/net/module/util/SvcParam-IA;)V

    return-void
.end method
