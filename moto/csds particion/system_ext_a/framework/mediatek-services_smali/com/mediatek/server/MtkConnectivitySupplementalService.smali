.class public Lcom/mediatek/server/MtkConnectivitySupplementalService;
.super Lcom/android/server/SystemService;
.source "MtkConnectivitySupplementalService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MtkConnectivitySupplementalService"


# instance fields
.field private final mTestSimHandler:Lcom/mediatek/net/networkstats/MtkTestSimHandler;

.field private final mTethering:Lcom/mediatek/net/tethering/TestModeTethering;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 17
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v0, Lcom/mediatek/net/tethering/TestModeTethering;

    invoke-direct {v0, p1}, Lcom/mediatek/net/tethering/TestModeTethering;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediatek/server/MtkConnectivitySupplementalService;->mTethering:Lcom/mediatek/net/tethering/TestModeTethering;

    .line 19
    new-instance v0, Lcom/mediatek/net/networkstats/MtkTestSimHandler;

    invoke-direct {v0, p1}, Lcom/mediatek/net/networkstats/MtkTestSimHandler;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mediatek/server/MtkConnectivitySupplementalService;->mTestSimHandler:Lcom/mediatek/net/networkstats/MtkTestSimHandler;

    .line 20
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 4
    .param p1, "phase"    # I

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onBootPhase: phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkConnectivitySupplementalService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_21

    .line 31
    iget-object v0, p0, Lcom/mediatek/server/MtkConnectivitySupplementalService;->mTethering:Lcom/mediatek/net/tethering/TestModeTethering;

    invoke-virtual {v0}, Lcom/mediatek/net/tethering/TestModeTethering;->initialize()V

    .line 33
    :cond_21
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 24
    const-string v0, "MtkConnectivitySupplementalService"

    const-string v1, "onStart"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    return-void
.end method
