.class public abstract Lcom/android/permission/persistence/IoUtils;
.super Ljava/lang/Object;
.source "IoUtils.java"


# direct methods
.method public static closeQuietly(Ljava/lang/AutoCloseable;)V
    .registers 1

    .line 35
    :try_start_0
    invoke-static {p0}, Lcom/android/permission/persistence/IoUtils$$ExternalSyntheticAutoCloseableDispatcher0;->m(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
