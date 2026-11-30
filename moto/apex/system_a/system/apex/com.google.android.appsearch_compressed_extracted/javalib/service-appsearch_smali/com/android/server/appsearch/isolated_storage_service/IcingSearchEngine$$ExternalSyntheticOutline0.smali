.class public abstract synthetic Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticOutline0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static m(Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;J)J
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->signalActivityEnds()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    sub-long/2addr v0, p1

    .line 9
    return-wide v0
.end method
