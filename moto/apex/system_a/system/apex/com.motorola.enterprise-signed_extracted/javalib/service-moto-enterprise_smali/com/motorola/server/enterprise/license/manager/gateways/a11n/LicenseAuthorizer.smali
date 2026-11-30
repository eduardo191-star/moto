.class public Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;
.super Ljava/lang/Object;
.source "LicenseAuthorizer.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/UserManager;)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mContext:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mUserManager:Landroid/os/UserManager;

    return-void
.end method

.method private static bytesToHex([B)Ljava/lang/String;
    .registers 7

    const/16 v0, 0x10

    .line 118
    new-array v0, v0, [C

    fill-array-data v0, :array_2e

    .line 120
    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [C

    const/4 v2, 0x0

    .line 122
    :goto_d
    array-length v3, p0

    if-ge v2, v3, :cond_27

    .line 123
    aget-byte v3, p0, v2

    and-int/lit16 v4, v3, 0xff

    mul-int/lit8 v5, v2, 0x2

    ushr-int/lit8 v4, v4, 0x4

    .line 124
    aget-char v4, v0, v4

    aput-char v4, v1, v5

    add-int/lit8 v5, v5, 0x1

    and-int/lit8 v3, v3, 0xf

    .line 125
    aget-char v3, v0, v3

    aput-char v3, v1, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 127
    :cond_27
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    return-object p0

    nop

    :array_2e
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method private getApplicationInfoAnyUser(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 3

    const/high16 p0, 0x400000

    .line 80
    :try_start_2
    invoke-virtual {p1, p2, p0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "getApplicationInfoAnyUser() - Package name not found: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 3

    .line 65
    const-string p0, "com.motorola.motosignature.app"

    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_13

    const-string p0, "com.motorola.motosignature2.app"

    .line 67
    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method private isSystemAppOrMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 5

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getApplicationInfoAnyUser(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 50
    :cond_8
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-lez v0, :cond_f

    return v1

    .line 54
    :cond_f
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public checkEnterpriseAdapterApp(I)V
    .registers 4

    .line 195
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 196
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    move-result-object p1

    .line 197
    const-string v1, "com.motorola.enterprise.adapter.service"

    .line 198
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 199
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_19

    return-void

    .line 202
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller is not authorized to access this API"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getFingerprintByUid(I)Ljava/lang/String;
    .registers 4

    .line 98
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getManagedModeAwareContext()Landroid/content/Context;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 99
    invoke-virtual {p0, v1, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    move-result-object p0

    .line 102
    :try_start_c
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/high16 v0, 0x8000000

    .line 103
    invoke-virtual {p1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 104
    const-string v0, "SHA1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 107
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object p1

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 108
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->bytesToHex([B)Ljava/lang/String;

    move-result-object p0
    :try_end_34
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_34} :catch_3b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_c .. :try_end_34} :catch_35

    return-object p0

    .line 112
    :catch_35
    const-string p0, "Unknown digest algorithm: SHA1"

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    goto :goto_4f

    .line 110
    :catch_3b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Non existing package name: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;)V

    .line 114
    :goto_4f
    const-string p0, ""

    return-object p0
.end method

.method public getManagedModeAwareContext()Landroid/content/Context;
    .registers 2

    .line 150
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_7

    goto :goto_9

    .line 151
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mContext:Landroid/content/Context;

    :goto_9
    return-object v0
.end method

.method public getManagedProfileContext()Landroid/content/Context;
    .registers 3

    .line 135
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 137
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    return-object p0

    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method public getManagedUserHandle()Landroid/os/UserHandle;
    .registers 5

    .line 159
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 160
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v2

    .line 161
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {p0, v2}, Landroid/os/UserManager;->getProfiles(I)Ljava/util/List;

    move-result-object p0

    .line 164
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/UserInfo;

    .line 165
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 166
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    .line 171
    :goto_2a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0
.end method

.method public getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;
    .registers 3

    .line 94
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isMotoOemConfig(I)Z
    .registers 3

    .line 189
    iget-object v0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 190
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    move-result-object p1

    .line 191
    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->packageIsMotoOemConfig(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public packageIsMotoOemConfig(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4

    if-eqz p2, :cond_17

    .line 178
    const-string v0, "com.motorola.oemconfig.rel"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "com.motorola.oemconfig.demo"

    .line 179
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 181
    :cond_12
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/license/manager/gateways/a11n/LicenseAuthorizer;->isSystemAppOrMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method
