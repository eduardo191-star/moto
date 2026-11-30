.class public Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public final driverDescription:Ljava/lang/String;

.field public final firmwareDescription:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 382
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 383
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    .line 384
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    return-void
.end method
