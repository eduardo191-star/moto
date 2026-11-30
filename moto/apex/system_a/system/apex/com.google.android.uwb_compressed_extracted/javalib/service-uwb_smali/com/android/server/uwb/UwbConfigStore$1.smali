.class Lcom/android/server/uwb/UwbConfigStore$1;
.super Landroid/util/SparseArray;
.source "UwbConfigStore.java"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 120
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 v0, 0x0

    .line 121
    const-string v1, "UwbConfigStore.bin"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 122
    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
