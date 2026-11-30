.class Lcom/android/server/wifi/hal/WifiChipHidlImpl$1;
.super Landroid/util/SparseIntArray;
.source "WifiChipHidlImpl.java"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 1593
    invoke-direct {p0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v0, 0x0

    .line 1594
    invoke-virtual {p0, v0, v0}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x1

    .line 1595
    invoke-virtual {p0, v0, v0}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x2

    const/4 v1, 0x3

    .line 1596
    invoke-virtual {p0, v0, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x4

    .line 1597
    invoke-virtual {p0, v1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method
