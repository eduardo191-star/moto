.class public final Lcom/android/server/adservices/PhFlags;
.super Ljava/lang/Object;
.source "PhFlags.java"

# interfaces
.implements Lcom/android/server/adservices/Flags;


# static fields
.field private static final sSingleton:Lcom/android/server/adservices/PhFlags;


# direct methods
.method public static synthetic $r8$lambda$fBLsfvPoek4Ry2ZnTSEpCXnchyU(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 3

    .line 74
    const-string v0, "adservices"

    invoke-static {v0, p0, p1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Lcom/android/server/adservices/PhFlags;

    invoke-direct {v0}, Lcom/android/server/adservices/PhFlags;-><init>()V

    sput-object v0, Lcom/android/server/adservices/PhFlags;->sSingleton:Lcom/android/server/adservices/PhFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getFlag(Ljava/lang/String;Z)Z
    .registers 3

    .line 72
    new-instance p0, Lcom/android/server/adservices/PhFlags$$ExternalSyntheticLambda0;

    invoke-direct {p0, p1, p2}, Lcom/android/server/adservices/PhFlags$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Z)V

    invoke-static {p0}, Lcom/android/server/adservices/BinderFlagReader;->readFlag(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static getInstance()Lcom/android/server/adservices/PhFlags;
    .registers 1

    .line 35
    sget-object v0, Lcom/android/server/adservices/PhFlags;->sSingleton:Lcom/android/server/adservices/PhFlags;

    return-object v0
.end method


# virtual methods
.method public getAdServicesSystemServiceEnabled()Z
    .registers 3

    .line 53
    const-string v0, "adservice_system_service_enabled"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/PhFlags;->getFlag(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public getEnableAtomicFileDatastoreBatchUpdateApiInSystemServer()Z
    .registers 3

    .line 65
    const-string v0, "AtomicFileDatastore__enable_batch_update_api_in_system_server"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/PhFlags;->getFlag(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public getEnableCelForSystemServer()Z
    .registers 3

    .line 58
    const-string v0, "ClientErrorLogging__enable_cel_for_system_server"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/adservices/PhFlags;->getFlag(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
