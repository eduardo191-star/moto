.class Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpv4Hint;
.super Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;
.source "SvcParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SvcParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SvcParamIpv4Hint"
.end annotation


# direct methods
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 4

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 238
    invoke-direct {p0, v0, p1, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamIpHint;-><init>(ILjava/nio/ByteBuffer;ILandroid/net/connectivity/com/android/net/module/util/SvcParam-IA;)V

    return-void
.end method
