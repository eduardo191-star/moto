.class Lcom/android/server/wifi/WifiShellCommand$13;
.super Landroid/util/SparseArray;
.source "WifiShellCommand.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;)V
    .registers 3

    .line 2075
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x0

    .line 2076
    const-string v0, "STA"

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x1

    .line 2077
    const-string v0, "AP"

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x2

    .line 2078
    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x3

    .line 2079
    const-string v0, "DIRECT"

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x4

    .line 2080
    const-string v0, "AWARE"

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
