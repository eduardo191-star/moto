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
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 3

    const/4 v0, 0x5

    .line 255
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SvcParam$SvcParamGeneric;-><init>(ILjava/nio/ByteBuffer;)V

    return-void
.end method
