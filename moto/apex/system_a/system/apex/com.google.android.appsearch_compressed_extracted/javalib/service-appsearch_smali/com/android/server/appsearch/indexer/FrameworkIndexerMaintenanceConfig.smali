.class public interface abstract Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static getConfigForIndexer(I)Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;
    .registers 3

    .line 1
    if-nez p0, :cond_5

    .line 2
    .line 3
    sget-object p0, Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerMaintenanceConfig;->INSTANCE:Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerMaintenanceConfig;

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_5
    const/4 v0, 0x1

    .line 7
    if-ne p0, v0, :cond_b

    .line 8
    .line 9
    sget-object p0, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;->INSTANCE:Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerMaintenanceConfig;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    const/4 v0, 0x2

    .line 13
    if-ne p0, v0, :cond_11

    .line 14
    .line 15
    sget-object p0, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerMaintenanceConfig;->INSTANCE:Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerMaintenanceConfig;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 19
    .line 20
    const-string v1, "Attempted to get config for invalid indexer type: "

    .line 21
    .line 22
    invoke-static {v1, p0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    throw v0
.end method


# virtual methods
.method public abstract getLocalService()Ljava/lang/Class;
.end method

.method public abstract getMinJobId()I
.end method
