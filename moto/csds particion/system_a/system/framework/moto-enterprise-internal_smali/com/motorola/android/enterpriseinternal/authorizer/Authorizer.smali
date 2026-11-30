.class public Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;
.super Ljava/lang/Object;
.source "Authorizer.java"


# static fields
.field public static final MINIMUM_VERSION_13_01_000:Ljava/lang/String; = "13.01.000"

.field public static final MINIMUM_VERSION_13_01_001:Ljava/lang/String; = "13.01.001"

.field public static final MINIMUM_VERSION_13_01_002:Ljava/lang/String; = "13.01.002"

.field public static final MINIMUM_VERSION_13_01_003:Ljava/lang/String; = "13.01.003"

.field public static final MINIMUM_VERSION_13_01_004:Ljava/lang/String; = "13.01.004"

.field public static final MINIMUM_VERSION_13_03_000:Ljava/lang/String; = "13.03.000"

.field public static final MINIMUM_VERSION_14_01_000:Ljava/lang/String; = "14.01.000"

.field public static final MINIMUM_VERSION_14_02_000:Ljava/lang/String; = "14.02.000"

.field public static final MINIMUM_VERSION_14_04_000:Ljava/lang/String; = "14.04.000"

.field public static final MINIMUM_VERSION_14_04_001:Ljava/lang/String; = "14.04.001"

.field public static final MINIMUM_VERSION_15_02_000:Ljava/lang/String; = "15.02.000"

.field private static final TAG:Ljava/lang/String; = "Authorizer"


# instance fields
.field private mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;


# direct methods
.method public constructor <init>(Lcom/motorola/internal/security/IMotoSecurityManagerService;)V
    .registers 3
    .param p1, "mService"    # Lcom/motorola/internal/security/IMotoSecurityManagerService;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    .line 52
    iput-object p1, p0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    .line 53
    return-void
.end method

.method private getVersion(Ljava/lang/String;)Ljava/lang/Long;
    .registers 3
    .param p1, "version"    # Ljava/lang/String;

    .line 87
    new-instance v0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method private isCompatible(Ljava/lang/String;)Z
    .registers 8
    .param p1, "version"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    invoke-interface {v0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getMotoSecurityVersion()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->getVersion(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    .line 82
    .local v0, "currentVersion":Ljava/lang/Long;
    invoke-direct {p0, p1}, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->getVersion(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    .line 83
    .local v1, "avaliabilityVersion":Ljava/lang/Long;
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1c

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    return v2
.end method

.method static synthetic lambda$getVersion$0(Ljava/lang/String;)Ljava/lang/Long;
    .registers 3
    .param p0, "version"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    const-string v0, "."

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public checkMinimumVersion(Ljava/lang/String;)V
    .registers 6
    .param p1, "version"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    if-eqz v0, :cond_45

    .line 69
    :try_start_4
    invoke-direct {p0, p1}, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->isCompatible(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 77
    nop

    .line 78
    return-void

    .line 70
    :cond_c
    new-instance v0, Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "API avaiable only in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", but platform version is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    .line 71
    invoke-interface {v2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getMotoSecurityVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;
    .end local p1    # "version":Ljava/lang/String;
    throw v0
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_35} :catch_35

    .line 73
    .restart local p0    # "this":Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;
    .restart local p1    # "version":Ljava/lang/String;
    :catch_35
    move-exception v0

    .line 74
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "Can\'t call the getMotoSecurityVersion()"

    .line 75
    .local v1, "message":Ljava/lang/String;
    const-string v2, "Authorizer"

    const-string v3, "Can\'t call the getMotoSecurityVersion()"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    new-instance v2, Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;

    invoke-direct {v2, v3, v0}, Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 65
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "message":Ljava/lang/String;
    :cond_45
    new-instance v0, Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;

    const-string v1, "MotoSecurityManagerService is null"

    invoke-direct {v0, v1}, Lcom/motorola/android/enterpriseinternal/exceptions/ApiUnavailableException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
