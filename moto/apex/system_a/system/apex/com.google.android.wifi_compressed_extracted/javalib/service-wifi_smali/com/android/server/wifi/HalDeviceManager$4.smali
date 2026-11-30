.class Lcom/android/server/wifi/HalDeviceManager$4;
.super Landroid/util/SparseArray;
.source "HalDeviceManager.java"


# instance fields
.field final synthetic val$createIfaceType:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;I)V
    .registers 3

    .line 975
    iput p2, p0, Lcom/android/server/wifi/HalDeviceManager$4;->val$createIfaceType:I

    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 p1, 0x1

    .line 976
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
