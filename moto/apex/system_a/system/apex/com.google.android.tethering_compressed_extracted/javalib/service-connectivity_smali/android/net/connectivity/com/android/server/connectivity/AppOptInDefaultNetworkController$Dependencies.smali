.class public Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;
.super Ljava/lang/Object;
.source "AppOptInDefaultNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# instance fields
.field private final mRoleManager:Landroid/app/role/RoleManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/role/RoleManager;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;->mRoleManager:Landroid/app/role/RoleManager;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public addOnRoleHoldersChangedListenerAsUser(Ljava/util/concurrent/Executor;Landroid/app/role/OnRoleHoldersChangedListener;Landroid/os/UserHandle;)V
    .registers 4

    .line 158
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;->mRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {p0, p1, p2, p3}, Landroid/app/role/RoleManager;->addOnRoleHoldersChangedListenerAsUser(Ljava/util/concurrent/Executor;Landroid/app/role/OnRoleHoldersChangedListener;Landroid/os/UserHandle;)V

    return-void
.end method

.method public getRoleHoldersAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;
    .registers 3

    .line 152
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;->mRoleManager:Landroid/app/role/RoleManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/role/RoleManager;->getRoleHoldersAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public supportConstrainedDataSatelliteOptIn(Landroid/content/Context;)Z
    .registers 2

    .line 163
    const-string p0, "constrained_data_satellite_optin"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
