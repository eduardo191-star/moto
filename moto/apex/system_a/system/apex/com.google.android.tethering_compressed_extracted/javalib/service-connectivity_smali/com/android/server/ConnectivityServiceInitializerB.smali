.class public final Lcom/android/server/ConnectivityServiceInitializerB;
.super Lcom/android/server/SystemService;
.source "ConnectivityServiceInitializerB.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static sIsRegistered:Z


# instance fields
.field private final mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    const-class v0, Lcom/android/server/ConnectivityServiceInitializerB;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ConnectivityServiceInitializerB;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 45
    sput-boolean v0, Lcom/android/server/ConnectivityServiceInitializerB;->sIsRegistered:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 48
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 50
    sget-boolean v0, Lcom/android/server/ConnectivityServiceInitializerB;->sIsRegistered:Z

    if-nez v0, :cond_11

    .line 51
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/VcnManagementService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ConnectivityServiceInitializerB;->mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;

    const/4 p0, 0x1

    .line 52
    sput-boolean p0, Lcom/android/server/ConnectivityServiceInitializerB;->sIsRegistered:Z

    return-void

    :cond_11
    const/4 p1, 0x0

    .line 54
    iput-object p1, p0, Lcom/android/server/ConnectivityServiceInitializerB;->mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;

    .line 55
    sget-object p0, Lcom/android/server/ConnectivityServiceInitializerB;->TAG:Ljava/lang/String;

    const-string p1, "Ignore this registration since VCN is already registered. It will happen when the mainline module prebuilt has updated to register the VCN but the platform change to remove registration is not merged."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    .line 76
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializerB;->mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;

    if-eqz v0, :cond_14

    const/16 v0, 0x226

    if-ne p1, v0, :cond_14

    .line 77
    sget-object p1, Lcom/android/server/ConnectivityServiceInitializerB;->TAG:Ljava/lang/String;

    const-string v0, "Starting vcn_management"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object p0, p0, Lcom/android/server/ConnectivityServiceInitializerB;->mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->systemReady()V

    :cond_14
    return-void
.end method

.method public onStart()V
    .registers 4

    .line 65
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializerB;->mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;

    if-eqz v0, :cond_13

    .line 66
    sget-object v0, Lcom/android/server/ConnectivityServiceInitializerB;->TAG:Ljava/lang/String;

    const-string v1, "Registering vcn_management"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v0, p0, Lcom/android/server/ConnectivityServiceInitializerB;->mVcnManagementService:Landroid/net/connectivity/com/android/server/VcnManagementService;

    const/4 v1, 0x0

    const-string v2, "vcn_management"

    invoke-virtual {p0, v2, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    :cond_13
    return-void
.end method
