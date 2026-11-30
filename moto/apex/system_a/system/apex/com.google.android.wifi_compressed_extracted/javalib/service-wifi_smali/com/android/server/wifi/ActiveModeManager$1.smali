.class Lcom/android/server/wifi/ActiveModeManager$1;
.super Ljava/lang/Object;
.source "ActiveModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$SoftApRole;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 75
    const-string p0, "ROLE_SOFTAP_TETHERED"

    return-object p0
.end method
