.class public Lcom/android/role/controller/util/SignedPackage;
.super Ljava/lang/Object;
.source "SignedPackage.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SignedPackage"


# instance fields
.field private final mCertificate:[B

.field private final mPackageName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    .line 59
    iput-object p2, p0, Lcom/android/role/controller/util/SignedPackage;->mCertificate:[B

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lcom/android/role/controller/util/SignedPackage;
    .registers 5

    .line 84
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2d

    const/4 v1, 0x0

    .line 86
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    .line 87
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 89
    :try_start_15
    new-instance v3, Landroid/content/pm/Signature;

    invoke-direct {v3, v0}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v2
    :try_end_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_1e} :catch_20

    move-object p0, v1

    goto :goto_2d

    :catch_20
    move-exception v0

    .line 91
    sget-object v1, Lcom/android/role/controller/util/SignedPackage;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Cannot parse signing certificate: "

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2

    .line 98
    :cond_2d
    :goto_2d
    new-instance v0, Lcom/android/role/controller/util/SignedPackage;

    invoke-direct {v0, p0, v2}, Lcom/android/role/controller/util/SignedPackage;-><init>(Ljava/lang/String;[B)V

    return-object v0
.end method

.method public static parseList(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 111
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 112
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 114
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v1, :cond_26

    aget-object v3, p0, v2

    .line 116
    invoke-static {v3}, Lcom/android/role/controller/util/SignedPackage;->parse(Ljava/lang/String;)Lcom/android/role/controller/util/SignedPackage;

    move-result-object v3

    if-eqz v3, :cond_23

    .line 118
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_26
    return-object v0
.end method


# virtual methods
.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 7

    .line 134
    iget-object v0, p0, Lcom/android/role/controller/util/SignedPackage;->mCertificate:[B

    .line 142
    iget-object v1, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_24

    .line 135
    invoke-static {v1, v0, p1, p2}, Lcom/android/role/controller/util/PackageUtils;->hasSigningCertificateAsUser(Ljava/lang/String;[BLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_5b

    .line 137
    sget-object p1, Lcom/android/role/controller/util/SignedPackage;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Package doesn\'t have required signing certificate: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 143
    :cond_24
    invoke-static {v1, p1, p2}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    if-nez p1, :cond_40

    .line 145
    sget-object p1, Lcom/android/role/controller/util/SignedPackage;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Cannot get ApplicationInfo for package: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 148
    :cond_40
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr p1, v2

    if-nez p1, :cond_5b

    .line 149
    sget-object p1, Lcom/android/role/controller/util/SignedPackage;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Package didn\'t specify a signing certificate and isn\'t a system app: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_5b
    return v2
.end method

.method public matches(Landroid/content/pm/ApplicationInfo;Landroid/content/Context;)Z
    .registers 7

    .line 168
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 171
    :cond_c
    iget-object v0, p0, Lcom/android/role/controller/util/SignedPackage;->mCertificate:[B

    const/4 v2, 0x1

    if-eqz v0, :cond_37

    .line 172
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 173
    iget-object v0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/role/controller/util/SignedPackage;->mCertificate:[B

    invoke-static {v0, v3, p1, p2}, Lcom/android/role/controller/util/PackageUtils;->hasSigningCertificateAsUser(Ljava/lang/String;[BLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_52

    .line 175
    sget-object p1, Lcom/android/role/controller/util/SignedPackage;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Package doesn\'t have required signing certificate: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 180
    :cond_37
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr p1, v2

    if-nez p1, :cond_52

    .line 181
    sget-object p1, Lcom/android/role/controller/util/SignedPackage;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Package didn\'t specify a signing certificate and isn\'t a system app: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/role/controller/util/SignedPackage;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_52
    return v2
.end method
