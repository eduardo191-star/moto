.class Lcom/android/server/wifi/HalDeviceManager$5;
.super Landroid/util/SparseArray;
.source "HalDeviceManager.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;)V
    .registers 4

    .line 2298
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x1

    .line 2300
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2301
    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
