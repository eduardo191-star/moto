.class public Lcom/mediatek/server/powerhal/PowerHalManager;
.super Ljava/lang/Object;
.source "PowerHalManager.java"


# static fields
.field public static final AMS_BOOST_TIME:I = 0x7d0

.field public static final ROTATE_BOOST_TIME:I = 0x7d0

.field public static final TAG:Ljava/lang/String; = "PowerHalManager"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public NotifyAppCrash(IILjava/lang/String;)V
    .registers 4
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;

    .line 58
    return-void
.end method

.method public notifyAppUninstall(Ljava/lang/String;)V
    .registers 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 59
    return-void
.end method

.method public setInstallationBoost(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .line 57
    return-void
.end method

.method public setRotationBoost(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .line 47
    return-void
.end method

.method public setSpeedDownload(I)V
    .registers 2
    .param p1, "timeoutMs"    # I

    .line 48
    return-void
.end method

.method public setWFD(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .line 49
    return-void
.end method
