.class public Lcom/mediatek/dx/DexOptExt;
.super Ljava/lang/Object;
.source "DexOptExt.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist notifyBeginDexopt(Ljava/lang/String;)V
    .registers 2
    .param p1, "pkg"    # Ljava/lang/String;

    .line 40
    return-void
.end method

.method public blacklist notifySpeedUp()V
    .registers 1

    .line 39
    return-void
.end method

.method public blacklist onStartProcess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;

    .line 38
    return-void
.end method
