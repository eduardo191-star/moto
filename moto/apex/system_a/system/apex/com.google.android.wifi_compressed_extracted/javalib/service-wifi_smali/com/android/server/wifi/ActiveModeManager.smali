.class public interface abstract Lcom/android/server/wifi/ActiveModeManager;
.super Ljava/lang/Object;
.source "ActiveModeManager.java"


# static fields
.field public static final ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

.field public static final ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

.field public static final ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

.field public static final ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

.field public static final ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

.field public static final ROLE_SOFTAP_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

.field public static final ROLE_SOFTAP_TETHERED:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$1;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_SOFTAP_TETHERED:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    .line 79
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$2;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$2;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_SOFTAP_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    .line 89
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$3;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$3;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 102
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$4;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$4;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    .line 109
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$5;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$5;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    .line 125
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$6;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$6;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 138
    new-instance v0, Lcom/android/server/wifi/ActiveModeManager$7;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeManager$7;-><init>()V

    sput-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    return-void
.end method


# virtual methods
.method public abstract dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract enableVerboseLogging(Z)V
.end method

.method public abstract getInterfaceName()Ljava/lang/String;
.end method

.method public abstract getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$Role;
.end method

.method public abstract getRequestorWs()Landroid/os/WorkSource;
.end method

.method public abstract getRole()Lcom/android/server/wifi/ActiveModeManager$Role;
.end method

.method public abstract stop()V
.end method
