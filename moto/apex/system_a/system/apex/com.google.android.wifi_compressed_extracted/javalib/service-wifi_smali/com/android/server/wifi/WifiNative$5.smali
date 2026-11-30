.class Lcom/android/server/wifi/WifiNative$5;
.super Landroid/util/SparseArray;
.source "WifiNative.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 3

    .line 4059
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x1

    .line 4060
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x3

    .line 4061
    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
