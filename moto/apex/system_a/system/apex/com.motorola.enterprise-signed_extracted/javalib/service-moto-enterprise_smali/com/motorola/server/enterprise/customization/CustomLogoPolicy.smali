.class public Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;
.super Ljava/lang/Object;
.source "CustomLogoPolicy.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mContext:Landroid/content/Context;

    return-void
.end method

.method private applyCustomLogoPolicy(Ljava/io/InputStream;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_1e

    .line 149
    :try_start_3
    invoke-static {}, Ljava/nio/file/FileSystems;->getDefault()Ljava/nio/file/FileSystem;

    move-result-object p0

    const-string p1, "/data/system/media/"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    .line 150
    invoke-virtual {p0, p1, p2}, Ljava/nio/file/FileSystem;->getPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 151
    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_14} :catch_15
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_14} :catch_15

    return v0

    :catch_15
    move-exception p0

    .line 154
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Couldn\'t delete custom logo. "

    invoke-direct {p1, p2, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 160
    :cond_1e
    :try_start_1e
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->saveImage(Ljava/io/InputStream;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2e

    .line 161
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Couldn\'t save custom logo image"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_2b} :catch_2c
    .catch Ljava/lang/NullPointerException; {:try_start_1e .. :try_end_2b} :catch_2c
    .catch Ljava/lang/SecurityException; {:try_start_1e .. :try_end_2b} :catch_2c

    return v0

    :catch_2c
    move-exception p0

    goto :goto_30

    :cond_2e
    const/4 p0, 0x1

    return p0

    .line 165
    :goto_30
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "Couldn\'t save custom logo image. "

    invoke-direct {p1, p2, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private saveImage(Ljava/io/InputStream;Ljava/lang/String;)Z
    .registers 9

    .line 178
    new-instance p0, Ljava/io/File;

    const-string v0, "/data/system/media/"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 179
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_18

    .line 180
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 181
    invoke-virtual {p0, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 182
    invoke-virtual {p0, v2, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 185
    :cond_18
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 190
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_29

    .line 191
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_31

    .line 193
    :cond_29
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p0

    if-eqz p0, :cond_31

    move p0, v2

    goto :goto_32

    :cond_31
    move p0, v1

    .line 196
    :goto_32
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const v3, 0x186a0

    .line 198
    new-array v3, v3, [B

    .line 199
    :goto_3c
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_47

    .line 200
    invoke-virtual {p2, v3, v1, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_3c

    .line 202
    :cond_47
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V

    .line 203
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    if-eqz p0, :cond_5c

    .line 206
    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    move-result p0

    if-eqz p0, :cond_5c

    .line 209
    invoke-virtual {v0, v2, v2}, Ljava/io/File;->setWritable(ZZ)Z

    move-result p0

    if-eqz p0, :cond_5c

    move v1, v2

    :cond_5c
    if-nez v1, :cond_68

    .line 215
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Problem while saving image. Deleting."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_68
    return v1
.end method


# virtual methods
.method public apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/Boolean;
    .registers 8

    .line 67
    invoke-virtual {p0, p3}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 70
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->preApply()V

    .line 72
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    if-eqz p1, :cond_44

    .line 77
    :try_start_c
    iget-object p3, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mContext:Landroid/content/Context;

    invoke-static {p3}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p3

    if-nez p3, :cond_21

    .line 79
    iget-object p3, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_45

    :catch_1f
    move-exception p1

    goto :goto_2a

    .line 81
    :cond_21
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_29
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_29} :catch_1f

    goto :goto_45

    .line 84
    :goto_2a
    sget-object p3, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t find custom logo image. Removing. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_44
    const/4 p1, 0x0

    .line 87
    :goto_45
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 89
    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    if-eqz p2, :cond_5b

    const/4 v0, 0x1

    if-eq p2, v0, :cond_50

    goto :goto_65

    .line 96
    :cond_50
    const-string p3, "shutdown.png"

    invoke-direct {p0, p1, p3}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->applyCustomLogoPolicy(Ljava/io/InputStream;Ljava/lang/String;)Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    goto :goto_65

    .line 93
    :cond_5b
    const-string p3, "sol.png"

    invoke-direct {p0, p1, p3}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->applyCustomLogoPolicy(Ljava/io/InputStream;Ljava/lang/String;)Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    :goto_65
    if-eqz p1, :cond_86

    .line 101
    :try_start_67
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_6a} :catch_6b

    goto :goto_86

    :catch_6b
    move-exception p1

    .line 105
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t close image input stream"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    :cond_86
    :goto_86
    invoke-virtual {p0, p3, p2}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->postApply(Ljava/lang/Boolean;I)V

    return-object p3
.end method

.method public getCustomShutdownLogoFilePath(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)Ljava/lang/String;
    .registers 3

    .line 131
    iget-boolean p0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomShutdownLogoState:Z

    if-nez p0, :cond_c

    invoke-virtual {p2}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->getCustomShutdownLogoState()Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 135
    :cond_c
    const-string p0, "content://com.motorola.server.enterprise.provider/customlogo?shutdown.png"

    return-object p0
.end method

.method protected postApply(Ljava/lang/Boolean;I)V
    .registers 4

    if-eqz p2, :cond_f

    const/4 v0, 0x1

    if-eq p2, v0, :cond_6

    goto :goto_17

    .line 122
    :cond_6
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomShutdownLogoState:Z

    goto :goto_17

    .line 119
    :cond_f
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mCustomBootLogoState:Z

    :goto_17
    return-void
.end method

.method protected preApply()V
    .registers 2

    .line 53
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    if-eqz p0, :cond_5

    return-void

    .line 54
    :cond_5
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string v0, "Invalid userData: null"

    invoke-direct {p0, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 227
    :try_start_2
    invoke-virtual {p0, v1, v0, p1}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/Boolean;

    const/4 v0, 0x1

    .line 228
    invoke-virtual {p0, v1, v0, p1}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/Boolean;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_9} :catch_a

    goto :goto_12

    :catch_a
    move-exception p0

    .line 230
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Cannot reset custom logo"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_12
    return-void
.end method

.method protected setUserData(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 235
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method
