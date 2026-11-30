.class public Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public final bandInfo:I

.field public final ifaceInfos:Ljava/util/List;

.field public final radioId:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .registers 4

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 411
    iput p1, p0, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->radioId:I

    .line 412
    iput p2, p0, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->bandInfo:I

    .line 413
    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    return-void
.end method
