.class Lcom/android/ranging/uwb/backend/internal/ConfigurationManager$3;
.super Ljava/lang/Object;
.source "ConfigurationManager.java"

# interfaces
.implements Lcom/android/ranging/uwb/backend/internal/UwbConfiguration;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAoaResultRequestMode()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getMultiNodeMode()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getRangingRoundUsage()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getStsConfig()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public isControllerTheInitiator()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method
