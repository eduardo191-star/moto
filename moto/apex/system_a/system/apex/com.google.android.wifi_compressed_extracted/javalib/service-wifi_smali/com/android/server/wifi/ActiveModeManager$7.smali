.class Lcom/android/server/wifi/ActiveModeManager$7;
.super Ljava/lang/Object;
.source "ActiveModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 142
    const-string p0, "ROLE_CLIENT_SECONDARY_LONG_LIVED"

    return-object p0
.end method
