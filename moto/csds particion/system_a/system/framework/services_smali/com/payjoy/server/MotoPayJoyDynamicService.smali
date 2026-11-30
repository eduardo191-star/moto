.class public Lcom/payjoy/server/MotoPayJoyDynamicService;
.super Lcom/android/server/SystemService;
.source "MotoPayJoyDynamicService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;,
        Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;
    }
.end annotation


# static fields
.field private static final DEBUG:Z


# instance fields
.field private mMotoRpmbHal:Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;

.field private mPackageManager:Landroid/content/pm/PackageManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMotoRpmbHal(Lcom/payjoy/server/MotoPayJoyDynamicService;)Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService;->mMotoRpmbHal:Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 47
    const-string v0, "ro.debuggable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    move v1, v2

    :cond_b
    sput-boolean v1, Lcom/payjoy/server/MotoPayJoyDynamicService;->DEBUG:Z

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 51
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 52
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 53
    new-instance v0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;

    invoke-direct {v0, p0}, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;-><init>(Lcom/payjoy/server/MotoPayJoyDynamicService;)V

    iput-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService;->mMotoRpmbHal:Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;

    .line 54
    return-void
.end method


# virtual methods
.method public final calculateHash([B)Ljava/lang/String;
    .registers 11
    .param p1, "bArr"    # [B

    .line 166
    const-string v0, "MotoPayJoyDynamicService"

    :try_start_2
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 167
    .local v1, "messageDigest":Ljava/security/MessageDigest;
    invoke-virtual {v1, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 168
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    .line 169
    .local v2, "digest":[B
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 170
    .local v3, "sb":Ljava/lang/StringBuilder;
    array-length v4, v2

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v4, :cond_31

    aget-byte v6, v2, v5

    .line 171
    .local v6, "b":B
    const-string v7, "%02x"

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    nop

    .end local v6    # "b":B
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 175
    .end local v1    # "messageDigest":Ljava/security/MessageDigest;
    .end local v2    # "digest":[B
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    :catch_2f
    move-exception v1

    goto :goto_4e

    .line 173
    .restart local v1    # "messageDigest":Ljava/security/MessageDigest;
    .restart local v2    # "digest":[B
    .restart local v3    # "sb":Ljava/lang/StringBuilder;
    :cond_31
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "@@@ calculateHash = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_4d} :catch_2f

    return-object v0

    .line 175
    .end local v1    # "messageDigest":Ljava/security/MessageDigest;
    .end local v2    # "digest":[B
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    :goto_4e
    nop

    .line 176
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    const-string v2, "Error in calculating hash"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 177
    const/4 v0, 0x0

    return-object v0
.end method

.method public final hasAccessPrivilege()Z
    .registers 11

    .line 133
    const/4 v0, 0x0

    .line 134
    .local v0, "packagesForUid":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 137
    .local v1, "signingInfo":Landroid/content/pm/SigningInfo;
    iget-object v2, p0, Lcom/payjoy/server/MotoPayJoyDynamicService;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 138
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "@@@ hasAccessPrivilege...ENTER...callingUid = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " packagesForUid = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MotoPayJoyDynamicService"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    const/4 v2, 0x0

    if-eqz v0, :cond_a0

    array-length v4, v0

    if-eqz v4, :cond_a0

    .line 141
    :try_start_34
    iget-object v4, p0, Lcom/payjoy/server/MotoPayJoyDynamicService;->mPackageManager:Landroid/content/pm/PackageManager;

    aget-object v5, v0, v2

    const/high16 v6, 0x8000000

    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    move-object v1, v4

    .line 142
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "@@@ calling APP =  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/payjoy/server/MotoPayJoyDynamicService;->mPackageManager:Landroid/content/pm/PackageManager;

    aget-object v7, v0, v2

    invoke-virtual {v5, v7, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_34 .. :try_end_5f} :catch_60

    .line 145
    goto :goto_66

    .line 143
    :catch_60
    move-exception v4

    .line 144
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v5, "PackageName was not found"

    invoke-static {v3, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    .end local v4    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_66
    if-eqz v1, :cond_78

    .line 147
    invoke-virtual {v1}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v4

    if-eqz v4, :cond_73

    invoke-virtual {v1}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v4

    goto :goto_77

    :cond_73
    invoke-virtual {v1}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object v4

    .local v4, "signatureArr":[Landroid/content/pm/Signature;
    :goto_77
    goto :goto_79

    .line 149
    .end local v4    # "signatureArr":[Landroid/content/pm/Signature;
    :cond_78
    const/4 v4, 0x0

    .line 151
    .restart local v4    # "signatureArr":[Landroid/content/pm/Signature;
    :goto_79
    if-eqz v4, :cond_a0

    array-length v5, v4

    if-eqz v5, :cond_a0

    .line 152
    array-length v5, v4

    move v6, v2

    :goto_80
    if-ge v6, v5, :cond_9f

    aget-object v7, v4, v6

    .line 153
    .local v7, "signature":Landroid/content/pm/Signature;
    invoke-virtual {v7}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/payjoy/server/MotoPayJoyDynamicService;->calculateHash([B)Ljava/lang/String;

    move-result-object v8

    const-string v9, "c68b0573942cf9d3cd42025823ec1cd6368c4ab375678cbe53812f81d17fbcf5"

    invoke-virtual {v9, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9b

    .line 154
    const-string v2, "@@@ hasAccessPrivilege...YES!!!"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    const/4 v2, 0x1

    return v2

    .line 153
    :cond_9b
    nop

    .line 152
    .end local v7    # "signature":Landroid/content/pm/Signature;
    add-int/lit8 v6, v6, 0x1

    goto :goto_80

    .line 158
    :cond_9f
    return v2

    .line 161
    .end local v4    # "signatureArr":[Landroid/content/pm/Signature;
    :cond_a0
    return v2
.end method

.method public onBootPhase(I)V
    .registers 2
    .param p1, "i"    # I

    .line 58
    nop

    .line 61
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 65
    new-instance v0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;

    invoke-direct {v0, p0}, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;-><init>(Lcom/payjoy/server/MotoPayJoyDynamicService;)V

    const-string v1, "moto_payjoy_dynamic"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 66
    return-void
.end method
