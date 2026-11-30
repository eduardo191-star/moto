.class Lcom/android/server/wifi/WifiNative$3;
.super Landroid/util/SparseArray;
.source "WifiNative.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 4

    .line 4034
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x1

    .line 4035
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4036
    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
