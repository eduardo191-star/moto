.class Lcom/android/server/wifi/WifiNative$4;
.super Landroid/util/SparseArray;
.source "WifiNative.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 3

    .line 4047
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x2

    .line 4048
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
