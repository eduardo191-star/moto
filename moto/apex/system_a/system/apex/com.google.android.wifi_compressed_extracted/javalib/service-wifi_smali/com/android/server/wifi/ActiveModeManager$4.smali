.class Lcom/android/server/wifi/ActiveModeManager$4;
.super Ljava/lang/Object;
.source "ActiveModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 105
    const-string p0, "ROLE_CLIENT_SECONDARY_TRANSIENT"

    return-object p0
.end method
