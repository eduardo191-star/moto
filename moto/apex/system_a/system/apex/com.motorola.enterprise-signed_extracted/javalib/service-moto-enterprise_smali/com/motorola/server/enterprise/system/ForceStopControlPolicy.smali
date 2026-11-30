.class public Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;
.super Ljava/lang/Object;
.source "ForceStopControlPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ForceStopControlPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static isPackageProtected(ILjava/lang/String;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 6

    .line 76
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getForceStopControlPackageList()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    .line 80
    :cond_c
    sget-object p1, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy$1;->$SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I

    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getForceStopControlManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p1, p1, p3

    const/4 p3, 0x1

    if-eq p1, p3, :cond_2a

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2a

    const/4 v1, 0x3

    if-eq p1, v1, :cond_22

    return v0

    .line 85
    :cond_22
    invoke-static {p2}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result p1

    if-ne p1, p0, :cond_29

    move v0, p3

    :cond_29
    return v0

    :cond_2a
    return p3
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 92
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 93
    sget-object v0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public setForceStopControlPolicy(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 8

    .line 33
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->slogd(Ljava/lang/String;)V

    .line 40
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getForceStopControlPackageList()Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-static {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 42
    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 43
    const-string p0, "New package name list is equal to old package name list."

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 47
    :cond_1b
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p2

    .line 49
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 51
    :try_start_23
    sget-object v2, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy$1;->$SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    if-eq v2, v3, :cond_45

    const/4 v3, 0x2

    if-eq v2, v3, :cond_45

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3f

    .line 60
    const-string p0, "Could not recognize managed mode type"

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->slogd(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_3d

    .line 64
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_3d
    move-exception p0

    goto :goto_74

    .line 57
    :cond_3f
    :try_start_3f
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->enablePackagesForManagedUser(Landroid/content/Context;Ljava/util/List;)V

    goto :goto_4a

    .line 54
    :cond_45
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/UserUtils;->enablePackagesForAllUsers(Landroid/content/Context;Ljava/util/List;)V
    :try_end_4a
    .catchall {:try_start_3f .. :try_end_4a} :catchall_3d

    .line 64
    :goto_4a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 67
    invoke-virtual {p3, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setForceStopControlManagedMode(Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 68
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setForceStopControlPackageList(Ljava/lang/String;)V

    .line 70
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Finished applying policy with Managed Mode Type "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " and Package Names: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 64
    :goto_74
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 65
    throw p0
.end method
