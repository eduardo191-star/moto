.class Lcom/android/server/wifi/WifiConfigStore$1;
.super Landroid/util/SparseArray;
.source "WifiConfigStore.java"


# direct methods
.method constructor <init>()V
    .registers 4

    .line 190
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    const/4 v0, 0x0

    .line 191
    const-string v1, "WifiConfigStore.xml"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 192
    const-string v2, "WifiConfigStoreSoftAp.xml"

    invoke-virtual {p0, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x2

    .line 193
    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x3

    .line 194
    const-string v1, "WifiConfigStoreNetworkSuggestions.xml"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x4

    .line 195
    invoke-virtual {p0, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x5

    .line 196
    const-string v1, "WifiConfigStoreAware.xml"

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
