.class Lcom/android/server/wifi/HalDeviceManager$1;
.super Landroid/util/SparseIntArray;
.source "HalDeviceManager.java"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 137
    invoke-direct {p0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v0, 0x0

    .line 138
    invoke-virtual {p0, v0, v0}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x1

    .line 139
    invoke-virtual {p0, v0, v0}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x2

    .line 140
    invoke-virtual {p0, v1, v0}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x3

    .line 141
    invoke-virtual {p0, v0, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x4

    .line 142
    invoke-virtual {p0, v1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method
