.class public Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field public final channel:I

.field public final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 396
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;->name:Ljava/lang/String;

    .line 397
    iput p2, p0, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;->channel:I

    return-void
.end method
