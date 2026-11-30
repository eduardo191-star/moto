.class Lcom/android/server/wifi/WifiServiceImpl$16;
.super Landroid/util/SparseIntArray;
.source "WifiServiceImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 3

    .line 8846
    invoke-direct {p0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 p1, 0x0

    .line 8847
    invoke-virtual {p0, p1, p1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 p1, 0x1

    .line 8848
    invoke-virtual {p0, p1, p1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x2

    .line 8849
    invoke-virtual {p0, v0, p1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 p1, 0x3

    .line 8850
    invoke-virtual {p0, p1, p1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 p1, 0x4

    .line 8851
    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method
