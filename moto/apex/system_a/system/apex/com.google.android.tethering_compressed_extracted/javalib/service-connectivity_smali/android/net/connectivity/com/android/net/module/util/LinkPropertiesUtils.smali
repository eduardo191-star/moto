.class public abstract Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils;
.super Ljava/lang/Object;
.source "LinkPropertiesUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;,
        Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareOrUpdateResult;
    }
.end annotation


# direct methods
.method public static compareAllAddresses(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_11

    .line 166
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object p0

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->map(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object p0

    goto :goto_12

    :cond_11
    move-object p0, v0

    :goto_12
    if-eqz p1, :cond_21

    .line 169
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object p1

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->map(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object v0

    .line 174
    :cond_21
    new-instance p1, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    invoke-direct {p1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    return-object p1
.end method
