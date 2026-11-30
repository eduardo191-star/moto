.class public Lcom/android/server/wifi/NetworkListSharedStoreData;
.super Lcom/android/server/wifi/NetworkListStoreData;
.source "NetworkListSharedStoreData.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/NetworkListStoreData;-><init>(Landroid/content/Context;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    return-void
.end method


# virtual methods
.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method
