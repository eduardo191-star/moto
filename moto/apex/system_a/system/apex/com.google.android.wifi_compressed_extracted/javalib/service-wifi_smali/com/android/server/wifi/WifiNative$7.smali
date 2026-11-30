.class Lcom/android/server/wifi/WifiNative$7;
.super Landroid/util/SparseArray;
.source "WifiNative.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 3

    .line 4086
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x1

    .line 4087
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
