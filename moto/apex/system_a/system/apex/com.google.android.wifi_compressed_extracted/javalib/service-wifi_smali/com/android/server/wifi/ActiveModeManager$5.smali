.class Lcom/android/server/wifi/ActiveModeManager$5;
.super Ljava/lang/Object;
.source "ActiveModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 1

    .line 112
    const-string p0, "ROLE_CLIENT_LOCAL_ONLY"

    return-object p0
.end method
