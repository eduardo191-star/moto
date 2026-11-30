.class public Lcom/motorola/android/enterprise/authorizer/Authorizer;
.super Ljava/lang/Object;
.source "Authorizer.java"


# static fields
.field public static final MINIMUM_VERSION_0101000:J = 0x18a88L

.field public static final MINIMUM_VERSION_1201000:J = 0x125368L

.field public static final MINIMUM_VERSION_1202000:J = 0x125750L

.field public static final MINIMUM_VERSION_1203000:J = 0x125b38L

.field public static final MINIMUM_VERSION_1301000:J = 0x13da08L

.field public static final MINIMUM_VERSION_1302000:J = 0x13ddf0L

.field public static final MINIMUM_VERSION_1303000:J = 0x13e1d8L

.field public static final MINIMUM_VERSION_1303001:J = 0x13e1d9L

.field public static final MINIMUM_VERSION_1401000:J = 0x1560a8L

.field public static final MINIMUM_VERSION_1402000:J = 0x156490L

.field public static final MINIMUM_VERSION_1403000:J = 0x156878L

.field public static final MINIMUM_VERSION_1404000:J = 0x156c60L

.field public static final MINIMUM_VERSION_1501000:J = 0x16e748L

.field public static final MINIMUM_VERSION_1501001:J = 0x16e749L

.field public static final MINIMUM_VERSION_1502000:J = 0x16eb30L

.field private static final TAG:Ljava/lang/String; = "Authorizer"


# instance fields
.field private mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;


# direct methods
.method public constructor <init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V
    .registers 3
    .param p1, "mService"    # Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/motorola/android/enterprise/authorizer/Authorizer;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 45
    iput-object p1, p0, Lcom/motorola/android/enterprise/authorizer/Authorizer;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 46
    return-void
.end method


# virtual methods
.method public checkMinimumVersion(J)V
    .registers 7
    .param p1, "version"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/enterprise/ApiUnavailableException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/motorola/android/enterprise/authorizer/Authorizer;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    const-string v1, "Authorizer"

    if-eqz v0, :cond_39

    .line 63
    :try_start_6
    iget-object v0, p0, Lcom/motorola/android/enterprise/authorizer/Authorizer;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getVersion()J

    move-result-wide v2

    cmp-long v0, v2, p1

    if-ltz v0, :cond_12

    .line 70
    nop

    .line 71
    return-void

    .line 64
    :cond_12
    new-instance v0, Lcom/motorola/android/enterprise/ApiUnavailableException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "API unavailable in version "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/motorola/android/enterprise/authorizer/Authorizer;
    .end local p1    # "version":J
    throw v0
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_2b} :catch_2b

    .line 66
    .restart local p0    # "this":Lcom/motorola/android/enterprise/authorizer/Authorizer;
    .restart local p1    # "version":J
    :catch_2b
    move-exception v0

    .line 67
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "Can\'t call the getVersion()"

    .line 68
    .local v2, "message":Ljava/lang/String;
    const-string v3, "Can\'t call the getVersion()"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    new-instance v1, Lcom/motorola/android/enterprise/ApiUnavailableException;

    invoke-direct {v1, v3, v0}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 58
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v2    # "message":Ljava/lang/String;
    :cond_39
    const-string v0, "MotoDevicePolicyManagerService is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    new-instance v1, Lcom/motorola/android/enterprise/ApiUnavailableException;

    invoke-direct {v1, v0}, Lcom/motorola/android/enterprise/ApiUnavailableException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
