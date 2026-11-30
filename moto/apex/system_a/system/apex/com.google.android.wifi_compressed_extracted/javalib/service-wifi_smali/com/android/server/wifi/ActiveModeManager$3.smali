.class Lcom/android/server/wifi/ActiveModeManager$3;
.super Ljava/lang/Object;
.source "ActiveModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$ClientRole;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 92
    const-string p0, "ROLE_CLIENT_SCAN_ONLY"

    return-object p0
.end method
