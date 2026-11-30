.class public Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;
.super Ljava/lang/Object;
.source "RemovePreloadedGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/RemovePreloadedGateway;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RemovePreloadedGatewayImpl"


# instance fields
.field mContext:Landroid/content/Context;

.field private mIsPackagedRemoved:Z


# direct methods
.method static bridge synthetic -$$Nest$fputmIsPackagedRemoved(Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mIsPackagedRemoved:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mIsPackagedRemoved:Z

    .line 39
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public removePreloadedPackage(Ljava/lang/String;)Z
    .registers 10

    .line 45
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 48
    :try_start_5
    iget-object v3, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 49
    invoke-virtual {v3, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    .line 50
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    .line 52
    iget v4, v4, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v6, 0x1

    and-int/2addr v4, v6

    const/4 v7, 0x2

    if-eqz v4, :cond_24

    .line 53
    invoke-virtual {v3, p1, v7, v2}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V

    .line 55
    iput-boolean v6, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mIsPackagedRemoved:Z

    goto :goto_30

    :catchall_20
    move-exception p0

    goto :goto_54

    :catch_22
    move-exception p1

    goto :goto_34

    .line 57
    :cond_24
    new-instance v4, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl$1;

    invoke-direct {v4, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl$1;-><init>(Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;)V

    .line 70
    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    .line 57
    invoke-virtual {v3, p1, v4, v7, v5}, Landroid/content/pm/PackageManager;->deletePackageAsUser(Ljava/lang/String;Landroid/content/pm/IPackageDeleteObserver;II)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_30} :catch_22
    .catchall {:try_start_5 .. :try_end_30} :catchall_20

    .line 77
    :goto_30
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_51

    .line 74
    :goto_34
    :try_start_34
    sget-object v3, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    iput-boolean v2, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mIsPackagedRemoved:Z
    :try_end_50
    .catchall {:try_start_34 .. :try_end_50} :catchall_20

    goto :goto_30

    .line 79
    :goto_51
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/RemovePreloadedGatewayImpl;->mIsPackagedRemoved:Z

    return p0

    .line 77
    :goto_54
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 78
    throw p0
.end method
