.class public Lcom/motorola/server/enterprise/license/manager/MotoEnterpriseLicenseService;
.super Lcom/android/server/SystemService;
.source "MotoEnterpriseLicenseService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# instance fields
.field private final mService:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 15

    .line 43
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-static {p1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    .line 46
    new-instance v8, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;

    invoke-direct {v8, p1, v0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;-><init>(Landroid/content/Context;Landroid/os/UserManager;)V

    .line 47
    new-instance v4, Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnrollmentRequester;

    invoke-direct {v4, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnrollmentRequester;-><init>(Landroid/content/Context;)V

    .line 49
    new-instance v0, Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnforcementRequester;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnforcementRequester;-><init>(Landroid/content/Context;)V

    .line 51
    new-instance v9, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;

    invoke-direct {v9}, Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;-><init>()V

    .line 52
    new-instance v10, Lcom/motorola/server/enterprise/license/manager/gateways/MotoDpmsInvokerImpl;

    invoke-direct {v10}, Lcom/motorola/server/enterprise/license/manager/gateways/MotoDpmsInvokerImpl;-><init>()V

    .line 54
    new-instance v11, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;

    invoke-direct {v11, p1, v8, v9}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V

    .line 55
    new-instance v12, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    move-object v1, v12

    move-object v2, p1

    move-object v3, v8

    move-object v5, v11

    move-object v6, v10

    move-object v7, v9

    invoke-direct/range {v1 .. v7}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnrollmentRequester;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;)V

    .line 57
    new-instance v1, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;

    invoke-direct {v1, v0, v9, v12, v10}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;-><init>(Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;Lcom/motorola/server/enterprise/license/manager/storage/LicenseMemoryStore;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;Lcom/motorola/server/enterprise/license/manager/domain/interfaces/MotoDpmsInvoker;)V

    .line 60
    new-instance v0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;

    invoke-direct {v0, v1, p1}, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;-><init>(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;Landroid/content/Context;)V

    .line 61
    new-instance v0, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;

    invoke-direct {v0, p1, v12}, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;)V

    .line 63
    invoke-static {v1}, Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;->init(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;)Lcom/motorola/server/enterprise/license/manager/main/LicenseManagerMain;

    .line 65
    new-instance p1, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;

    invoke-direct {p1, v12, v11, v1, v8}, Lcom/motorola/server/enterprise/license/manager/controllers/MotoEnterpriseLicenseManagerImpl;-><init>(Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseValidator;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnforcer;Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/MotoEnterpriseLicenseService;->mService:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public onStart()V
    .registers 3

    .line 71
    const-string v0, "onStart()"

    invoke-static {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->i(Ljava/lang/String;)V

    .line 72
    const-string v0, "mot_ent_license_service"

    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/MotoEnterpriseLicenseService;->mService:Landroid/os/IBinder;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
