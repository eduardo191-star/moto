.class public Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;
.super Lcom/android/server/backup/fullbackup/FullBackupTask;
.source "PerformAdbBackupTask.java"

# interfaces
.implements Lcom/android/server/backup/BackupRestoreTask;


# instance fields
.field private final mAllApps:Z

.field private final mBackupEligibilityRules:Lcom/android/server/backup/utils/BackupEligibilityRules;

.field private final mCompress:Z

.field private final mCurrentOpToken:I

.field private final mCurrentPassword:Ljava/lang/String;

.field private mCurrentTarget:Landroid/content/pm/PackageInfo;

.field private final mDoWidgets:Z

.field private final mEncryptPassword:Ljava/lang/String;

.field private final mIncludeApks:Z

.field private final mIncludeObbs:Z

.field private final mIncludeShared:Z

.field private final mIncludeSystem:Z

.field private final mKeyValue:Z

.field private final mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mOperationStorage:Lcom/android/server/backup/OperationStorage;

.field private final mOutputFile:Landroid/os/ParcelFileDescriptor;

.field private final mPackages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/backup/UserBackupManagerService;Lcom/android/server/backup/OperationStorage;Landroid/os/ParcelFileDescriptor;Landroid/app/backup/IFullBackupRestoreObserver;ZZZZLjava/lang/String;Ljava/lang/String;ZZZZ[Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/android/server/backup/utils/BackupEligibilityRules;)V
    .registers 34
    .param p1, "backupManagerService"    # Lcom/android/server/backup/UserBackupManagerService;
    .param p2, "operationStorage"    # Lcom/android/server/backup/OperationStorage;
    .param p3, "fd"    # Landroid/os/ParcelFileDescriptor;
    .param p4, "observer"    # Landroid/app/backup/IFullBackupRestoreObserver;
    .param p5, "includeApks"    # Z
    .param p6, "includeObbs"    # Z
    .param p7, "includeShared"    # Z
    .param p8, "doWidgets"    # Z
    .param p9, "curPassword"    # Ljava/lang/String;
    .param p10, "encryptPassword"    # Ljava/lang/String;
    .param p11, "doAllApps"    # Z
    .param p12, "doSystem"    # Z
    .param p13, "doCompress"    # Z
    .param p14, "doKeyValue"    # Z
    .param p15, "packages"    # [Ljava/lang/String;
    .param p16, "latch"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p17, "backupEligibilityRules"    # Lcom/android/server/backup/utils/BackupEligibilityRules;

    .line 98
    move-object/from16 v0, p0

    move-object/from16 v1, p9

    move-object/from16 v2, p10

    move-object/from16 v3, p4

    invoke-direct {v0, v3}, Lcom/android/server/backup/fullbackup/FullBackupTask;-><init>(Landroid/app/backup/IFullBackupRestoreObserver;)V

    .line 99
    move-object/from16 v4, p1

    iput-object v4, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    .line 100
    move-object/from16 v5, p2

    iput-object v5, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOperationStorage:Lcom/android/server/backup/OperationStorage;

    .line 101
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/backup/UserBackupManagerService;->generateRandomIntegerToken()I

    move-result v6

    iput v6, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentOpToken:I

    .line 102
    move-object/from16 v6, p16

    iput-object v6, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 104
    move-object/from16 v7, p3

    iput-object v7, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    .line 105
    move/from16 v8, p5

    iput-boolean v8, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeApks:Z

    .line 106
    move/from16 v9, p6

    iput-boolean v9, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeObbs:Z

    .line 107
    move/from16 v10, p7

    iput-boolean v10, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeShared:Z

    .line 108
    move/from16 v11, p8

    iput-boolean v11, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mDoWidgets:Z

    .line 109
    move/from16 v12, p11

    iput-boolean v12, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mAllApps:Z

    .line 110
    move/from16 v13, p12

    iput-boolean v13, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeSystem:Z

    .line 111
    if-nez p15, :cond_41

    .line 112
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    goto :goto_4a

    .line 113
    :cond_41
    new-instance v14, Ljava/util/ArrayList;

    invoke-static/range {p15 .. p15}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_4a
    iput-object v14, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mPackages:Ljava/util/ArrayList;

    .line 114
    iput-object v1, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentPassword:Ljava/lang/String;

    .line 119
    if-eqz v2, :cond_58

    const-string v14, ""

    invoke-virtual {v14, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_59

    :cond_58
    goto :goto_5c

    .line 122
    :cond_59
    iput-object v2, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mEncryptPassword:Ljava/lang/String;

    goto :goto_5e

    .line 120
    :goto_5c
    iput-object v1, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mEncryptPassword:Ljava/lang/String;

    .line 127
    :goto_5e
    move/from16 v14, p13

    iput-boolean v14, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCompress:Z

    .line 128
    move/from16 v15, p14

    iput-boolean v15, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mKeyValue:Z

    .line 129
    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mBackupEligibilityRules:Lcom/android/server/backup/utils/BackupEligibilityRules;

    .line 130
    return-void
.end method

.method private addPackagesToSet(Ljava/util/TreeMap;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PackageInfo;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 133
    .local p1, "set":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .local p2, "pkgNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 134
    .local v1, "pkgName":Ljava/lang/String;
    invoke-virtual {p1, v1}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    .line 136
    :try_start_16
    iget-object v2, p0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v2}, Lcom/android/server/backup/UserBackupManagerService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/high16 v3, 0x8000000

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 139
    .local v2, "info":Landroid/content/pm/PackageInfo;
    invoke-virtual {p1, v1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_25} :catch_27

    .line 142
    nop

    .end local v2    # "info":Landroid/content/pm/PackageInfo;
    goto :goto_43

    .line 140
    :catch_27
    move-exception v2

    .line 141
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", skipping"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "BackupManagerService"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    .end local v1    # "pkgName":Ljava/lang/String;
    .end local v2    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_43
    :goto_43
    goto :goto_4

    .line 145
    :cond_44
    return-void
.end method

.method private emitAesBackupHeader(Ljava/lang/StringBuilder;Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .registers 20
    .param p1, "headerbuf"    # Ljava/lang/StringBuilder;
    .param p2, "ofstream"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    .line 151
    const/16 v3, 0x200

    invoke-virtual {v2, v3}, Lcom/android/server/backup/UserBackupManagerService;->randomBytes(I)[B

    move-result-object v2

    .line 152
    .local v2, "newUserSalt":[B
    iget-object v4, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mEncryptPassword:Ljava/lang/String;

    .line 153
    const-string v5, "PBKDF2WithHmacSHA1"

    const/16 v6, 0x2710

    invoke-static {v5, v4, v2, v6}, Lcom/android/server/backup/utils/PasswordUtils;->buildPasswordKey(Ljava/lang/String;Ljava/lang/String;[BI)Ljavax/crypto/SecretKey;

    move-result-object v4

    .line 158
    .local v4, "userKey":Ljavax/crypto/SecretKey;
    const/16 v7, 0x20

    new-array v7, v7, [B

    .line 159
    .local v7, "encryptionKey":[B
    iget-object v8, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v8}, Lcom/android/server/backup/UserBackupManagerService;->getRng()Ljava/security/SecureRandom;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 160
    iget-object v8, v0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    .line 161
    invoke-virtual {v8, v3}, Lcom/android/server/backup/UserBackupManagerService;->randomBytes(I)[B

    move-result-object v3

    .line 164
    .local v3, "checksumSalt":[B
    const-string v8, "AES/CBC/PKCS5Padding"

    invoke-static {v8}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v9

    .line 165
    .local v9, "c":Ljavax/crypto/Cipher;
    new-instance v10, Ljavax/crypto/spec/SecretKeySpec;

    const-string v11, "AES"

    invoke-direct {v10, v7, v11}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 166
    .local v10, "encryptionKeySpec":Ljavax/crypto/spec/SecretKeySpec;
    const/4 v11, 0x1

    invoke-virtual {v9, v11, v10}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 167
    new-instance v12, Ljavax/crypto/CipherOutputStream;

    move-object/from16 v13, p2

    invoke-direct {v12, v13, v9}, Ljavax/crypto/CipherOutputStream;-><init>(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V

    .line 170
    .local v12, "finalOutput":Ljava/io/OutputStream;
    const-string v14, "AES-256"

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    const/16 v14, 0xa

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 173
    invoke-static {v2}, Lcom/android/server/backup/utils/PasswordUtils;->byteArrayToHex([B)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 176
    invoke-static {v3}, Lcom/android/server/backup/utils/PasswordUtils;->byteArrayToHex([B)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 179
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 183
    invoke-static {v8}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v8

    .line 184
    .local v8, "mkC":Ljavax/crypto/Cipher;
    invoke-virtual {v8, v11, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 186
    invoke-virtual {v8}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v11

    .line 187
    .local v11, "IV":[B
    invoke-static {v11}, Lcom/android/server/backup/utils/PasswordUtils;->byteArrayToHex([B)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 200
    invoke-virtual {v9}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v11

    .line 201
    invoke-virtual {v10}, Ljavax/crypto/spec/SecretKeySpec;->getEncoded()[B

    move-result-object v15

    .line 202
    .local v15, "mk":[B
    nop

    .line 204
    invoke-virtual {v10}, Ljavax/crypto/spec/SecretKeySpec;->getEncoded()[B

    move-result-object v14

    .line 203
    invoke-static {v5, v14, v3, v6}, Lcom/android/server/backup/utils/PasswordUtils;->makeKeyChecksum(Ljava/lang/String;[B[BI)[B

    move-result-object v5

    .line 207
    .local v5, "checksum":[B
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    array-length v14, v11

    array-length v0, v15

    add-int/2addr v14, v0

    array-length v0, v5

    add-int/2addr v14, v0

    add-int/lit8 v14, v14, 0x3

    invoke-direct {v6, v14}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    move-object v0, v6

    .line 209
    .local v0, "blob":Ljava/io/ByteArrayOutputStream;
    new-instance v6, Ljava/io/DataOutputStream;

    invoke-direct {v6, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 210
    .local v6, "mkOut":Ljava/io/DataOutputStream;
    array-length v14, v11

    invoke-virtual {v6, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 211
    invoke-virtual {v6, v11}, Ljava/io/DataOutputStream;->write([B)V

    .line 212
    array-length v14, v15

    invoke-virtual {v6, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 213
    invoke-virtual {v6, v15}, Ljava/io/DataOutputStream;->write([B)V

    .line 214
    array-length v14, v5

    invoke-virtual {v6, v14}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 215
    invoke-virtual {v6, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 216
    invoke-virtual {v6}, Ljava/io/DataOutputStream;->flush()V

    .line 217
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v14

    invoke-virtual {v8, v14}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v14

    .line 218
    .local v14, "encryptedMk":[B
    move-object/from16 v16, v0

    .end local v0    # "blob":Ljava/io/ByteArrayOutputStream;
    .local v16, "blob":Ljava/io/ByteArrayOutputStream;
    invoke-static {v14}, Lcom/android/server/backup/utils/PasswordUtils;->byteArrayToHex([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    const/16 v0, 0xa

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 221
    return-object v12
.end method

.method private finalizeBackup(Ljava/io/OutputStream;)V
    .registers 5
    .param p1, "out"    # Ljava/io/OutputStream;

    .line 227
    const/16 v0, 0x400

    :try_start_2
    new-array v0, v0, [B

    .line 228
    .local v0, "eof":[B
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_7} :catch_8

    .line 231
    .end local v0    # "eof":[B
    goto :goto_10

    .line 229
    :catch_8
    move-exception v0

    .line 230
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "BackupManagerService"

    const-string v2, "Error attempting to finalize backup stream"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    .end local v0    # "e":Ljava/io/IOException;
    :goto_10
    return-void
.end method


# virtual methods
.method public execute()V
    .registers 1

    .line 492
    return-void
.end method

.method public handleCancel(Z)V
    .registers 5
    .param p1, "cancelAll"    # Z

    .line 501
    iget-object v0, p0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentTarget:Landroid/content/pm/PackageInfo;

    .line 503
    .local v0, "target":Landroid/content/pm/PackageInfo;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adb backup cancel of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BackupManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    if-eqz v0, :cond_23

    .line 506
    iget-object v1, p0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    iget-object v2, p0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentTarget:Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, v2}, Lcom/android/server/backup/UserBackupManagerService;->tearDownAgentAndKill(Landroid/content/pm/ApplicationInfo;)V

    .line 508
    :cond_23
    iget-object v1, p0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOperationStorage:Lcom/android/server/backup/OperationStorage;

    iget v2, p0, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentOpToken:I

    invoke-interface {v1, v2}, Lcom/android/server/backup/OperationStorage;->removeOperation(I)V

    .line 509
    return-void
.end method

.method public operationComplete(J)V
    .registers 3
    .param p1, "result"    # J

    .line 497
    return-void
.end method

.method public run()V
    .registers 38

    .line 236
    move-object/from16 v14, p0

    iget-boolean v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mKeyValue:Z

    if-eqz v0, :cond_9

    const-string v0, ", including key-value backups"

    goto :goto_b

    :cond_9
    const-string v0, ""

    :goto_b
    move-object v15, v0

    .line 237
    .local v15, "includeKeyValue":Ljava/lang/String;
    const-string v0, "BackupManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "--- Performing adb backup"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ---"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    move-object v13, v0

    .line 240
    .local v13, "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    new-instance v0, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;

    iget-object v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;-><init>(Lcom/android/server/backup/UserBackupManagerService;)V

    move-object v12, v0

    .line 242
    .local v12, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    invoke-virtual {v12}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;->establish()V

    .line 244
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendStartBackup()V

    .line 245
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    .line 248
    .local v11, "pm":Landroid/content/pm/PackageManager;
    iget-boolean v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mAllApps:Z

    const/4 v10, 0x1

    if-eqz v0, :cond_6c

    .line 249
    const/high16 v0, 0x8000000

    invoke-virtual {v11, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v0

    .line 251
    .local v0, "allPackages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_6c

    .line 252
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 254
    .local v2, "pkg":Landroid/content/pm/PackageInfo;
    iget-boolean v3, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeSystem:Z

    if-nez v3, :cond_64

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v3, v10

    if-nez v3, :cond_69

    .line 256
    :cond_64
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v13, v3, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    .end local v2    # "pkg":Landroid/content/pm/PackageInfo;
    :cond_69
    add-int/lit8 v1, v1, 0x1

    goto :goto_4d

    .line 263
    .end local v0    # "allPackages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/PackageInfo;>;"
    .end local v1    # "i":I
    :cond_6c
    iget-boolean v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mDoWidgets:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7b

    .line 265
    nop

    .line 266
    invoke-static {v1}, Lcom/android/server/AppWidgetBackupBridge;->getWidgetParticipants(I)Ljava/util/List;

    move-result-object v0

    .line 267
    .local v0, "pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_7b

    .line 278
    invoke-direct {v14, v13, v0}, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->addPackagesToSet(Ljava/util/TreeMap;Ljava/util/List;)V

    .line 285
    .end local v0    # "pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_7b
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mPackages:Ljava/util/ArrayList;

    if-eqz v0, :cond_84

    .line 286
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mPackages:Ljava/util/ArrayList;

    invoke-direct {v14, v13, v0}, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->addPackagesToSet(Ljava/util/TreeMap;Ljava/util/List;)V

    .line 293
    :cond_84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    .line 294
    .local v8, "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    invoke-virtual {v13}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    .line 295
    .local v16, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;>;"
    :goto_92
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_107

    .line 296
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInfo;

    .line 297
    .local v0, "pkg":Landroid/content/pm/PackageInfo;
    iget-object v2, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mBackupEligibilityRules:Lcom/android/server/backup/utils/BackupEligibilityRules;

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v2, v3}, Lcom/android/server/backup/utils/BackupEligibilityRules;->appIsEligibleForBackup(Landroid/content/pm/ApplicationInfo;)Z

    move-result v2

    nop

    if-eqz v2, :cond_e6

    iget-object v2, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mBackupEligibilityRules:Lcom/android/server/backup/utils/BackupEligibilityRules;

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 298
    invoke-virtual {v2, v3}, Lcom/android/server/backup/utils/BackupEligibilityRules;->appIsStopped(Landroid/content/pm/ApplicationInfo;)Z

    move-result v2

    if-eqz v2, :cond_ba

    goto :goto_e6

    .line 304
    :cond_ba
    iget-object v2, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mBackupEligibilityRules:Lcom/android/server/backup/utils/BackupEligibilityRules;

    invoke-virtual {v2, v0}, Lcom/android/server/backup/utils/BackupEligibilityRules;->appIsKeyValueOnly(Landroid/content/pm/PackageInfo;)Z

    move-result v2

    if-eqz v2, :cond_106

    .line 305
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->remove()V

    .line 307
    const-string v2, "BackupManagerService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is key-value."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_106

    .line 299
    :cond_e6
    :goto_e6
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->remove()V

    .line 301
    const-string v2, "BackupManagerService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " is not eligible for backup, removing."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    .end local v0    # "pkg":Landroid/content/pm/PackageInfo;
    :cond_106
    :goto_106
    goto :goto_92

    .line 315
    :cond_107
    new-instance v0, Ljava/util/ArrayList;

    .line 316
    invoke-virtual {v13}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v9, v0

    .line 317
    .local v9, "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v2, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    move-object v7, v0

    .line 318
    .local v7, "ofstream":Ljava/io/FileOutputStream;
    const/4 v2, 0x0

    .line 320
    .local v2, "out":Ljava/io/OutputStream;
    const/4 v3, 0x0

    .line 322
    .local v3, "pkg":Landroid/content/pm/PackageInfo;
    :try_start_11f
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mEncryptPassword:Ljava/lang/String;
    :try_end_121
    .catch Landroid/os/RemoteException; {:try_start_11f .. :try_end_121} :catch_5f3
    .catch Ljava/lang/Exception; {:try_start_11f .. :try_end_121} :catch_5e5
    .catchall {:try_start_11f .. :try_end_121} :catchall_561

    if-eqz v0, :cond_15b

    :try_start_123
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mEncryptPassword:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_129
    .catch Landroid/os/RemoteException; {:try_start_123 .. :try_end_129} :catch_14c
    .catch Ljava/lang/Exception; {:try_start_123 .. :try_end_129} :catch_13d
    .catchall {:try_start_123 .. :try_end_129} :catchall_12d

    if-lez v0, :cond_15b

    move v0, v10

    goto :goto_15c

    .line 466
    :catchall_12d
    move-exception v0

    move-object v1, v0

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_690

    .line 463
    :catch_13d
    move-exception v0

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_601

    .line 461
    :catch_14c
    move-exception v0

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_648

    .line 322
    :cond_15b
    move v0, v1

    :goto_15c
    move/from16 v17, v0

    .line 324
    .local v17, "encrypting":Z
    move-object v4, v7

    .line 328
    .local v4, "finalOutput":Ljava/io/OutputStream;
    :try_start_15f
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    iget-object v5, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentPassword:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lcom/android/server/backup/UserBackupManagerService;->backupPasswordMatches(Ljava/lang/String;)Z

    move-result v0
    :try_end_167
    .catch Landroid/os/RemoteException; {:try_start_15f .. :try_end_167} :catch_5f3
    .catch Ljava/lang/Exception; {:try_start_15f .. :try_end_167} :catch_5e5
    .catchall {:try_start_15f .. :try_end_167} :catchall_561

    if-nez v0, :cond_1c4

    .line 330
    :try_start_169
    const-string v0, "BackupManagerService"

    const-string v1, "Backup password mismatch; aborting"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_170
    .catch Landroid/os/RemoteException; {:try_start_169 .. :try_end_170} :catch_14c
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_170} :catch_13d
    .catchall {:try_start_169 .. :try_end_170} :catchall_12d

    .line 467
    if-eqz v2, :cond_17b

    .line 468
    :try_start_172
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 469
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_17b

    .line 472
    :catch_179
    move-exception v0

    goto :goto_181

    .line 471
    :cond_17b
    :goto_17b
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_180
    .catch Ljava/io/IOException; {:try_start_172 .. :try_end_180} :catch_179

    .line 474
    goto :goto_19c

    .line 472
    :goto_181
    nop

    .line 473
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "BackupManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IO error closing adb backup file: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    .end local v0    # "e":Ljava/io/IOException;
    :goto_19c
    iget-object v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v1

    .line 476
    :try_start_19f
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 478
    monitor-exit v1
    :try_end_1aa
    .catchall {:try_start_19f .. :try_end_1aa} :catchall_1c1

    .line 479
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendEndBackup()V

    .line 480
    invoke-virtual {v12}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;->tearDown()V

    .line 482
    const-string v0, "BackupManagerService"

    const-string v1, "Full backup pass complete."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService;->getWakelock()Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;->release()V

    .line 332
    return-void

    .line 478
    :catchall_1c1
    move-exception v0

    :try_start_1c2
    monitor-exit v1
    :try_end_1c3
    .catchall {:try_start_1c2 .. :try_end_1c3} :catchall_1c1

    throw v0

    .line 360
    :cond_1c4
    :try_start_1c4
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v5, 0x400

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v6, v0

    .line 362
    .local v6, "headerbuf":Ljava/lang/StringBuilder;
    const-string v0, "ANDROID BACKUP\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    const/4 v0, 0x5

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 364
    iget-boolean v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCompress:Z
    :try_end_1d7
    .catch Landroid/os/RemoteException; {:try_start_1c4 .. :try_end_1d7} :catch_5f3
    .catch Ljava/lang/Exception; {:try_start_1c4 .. :try_end_1d7} :catch_5e5
    .catchall {:try_start_1c4 .. :try_end_1d7} :catchall_561

    if-eqz v0, :cond_1dc

    :try_start_1d9
    const-string v0, "\n1\n"
    :try_end_1db
    .catch Landroid/os/RemoteException; {:try_start_1d9 .. :try_end_1db} :catch_14c
    .catch Ljava/lang/Exception; {:try_start_1d9 .. :try_end_1db} :catch_13d
    .catchall {:try_start_1d9 .. :try_end_1db} :catchall_12d

    goto :goto_1de

    :cond_1dc
    :try_start_1dc
    const-string v0, "\n0\n"

    :goto_1de
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1e1
    .catch Landroid/os/RemoteException; {:try_start_1dc .. :try_end_1e1} :catch_5f3
    .catch Ljava/lang/Exception; {:try_start_1dc .. :try_end_1e1} :catch_5e5
    .catchall {:try_start_1dc .. :try_end_1e1} :catchall_561

    .line 368
    if-eqz v17, :cond_1fa

    .line 369
    :try_start_1e3
    invoke-direct {v14, v6, v4}, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->emitAesBackupHeader(Ljava/lang/StringBuilder;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_1e7
    .catch Ljava/lang/Exception; {:try_start_1e3 .. :try_end_1e7} :catch_1e9
    .catchall {:try_start_1e3 .. :try_end_1e7} :catchall_12d

    move-object v4, v0

    goto :goto_200

    .line 384
    :catch_1e9
    move-exception v0

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_580

    .line 371
    :cond_1fa
    :try_start_1fa
    const-string/jumbo v0, "none\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    :goto_200
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "UTF-8"

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 375
    .local v0, "header":[B
    invoke-virtual {v7, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 378
    iget-boolean v5, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCompress:Z
    :try_end_20f
    .catch Ljava/lang/Exception; {:try_start_1fa .. :try_end_20f} :catch_571
    .catchall {:try_start_1fa .. :try_end_20f} :catchall_561

    if-eqz v5, :cond_222

    .line 379
    :try_start_211
    new-instance v5, Ljava/util/zip/Deflater;

    const/16 v1, 0x9

    invoke-direct {v5, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    move-object v1, v5

    .line 380
    .local v1, "deflater":Ljava/util/zip/Deflater;
    new-instance v5, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {v5, v4, v1, v10}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;Z)V
    :try_end_21e
    .catch Ljava/lang/Exception; {:try_start_211 .. :try_end_21e} :catch_1e9
    .catchall {:try_start_211 .. :try_end_21e} :catchall_12d

    move-object v4, v5

    move-object/from16 v19, v4

    goto :goto_224

    .line 378
    .end local v1    # "deflater":Ljava/util/zip/Deflater;
    :cond_222
    move-object/from16 v19, v4

    .line 383
    .end local v4    # "finalOutput":Ljava/io/OutputStream;
    .local v19, "finalOutput":Ljava/io/OutputStream;
    :goto_224
    move-object/from16 v5, v19

    .line 388
    .end local v0    # "header":[B
    .end local v2    # "out":Ljava/io/OutputStream;
    .local v5, "out":Ljava/io/OutputStream;
    nop

    .line 391
    :try_start_227
    iget-boolean v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeShared:Z
    :try_end_229
    .catch Landroid/os/RemoteException; {:try_start_227 .. :try_end_229} :catch_551
    .catch Ljava/lang/Exception; {:try_start_227 .. :try_end_229} :catch_541
    .catchall {:try_start_227 .. :try_end_229} :catchall_530

    if-eqz v0, :cond_277

    .line 393
    :try_start_22b
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.android.sharedstoragebackup"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    move-object v3, v0

    .line 395
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_23c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_22b .. :try_end_23c} :catch_26e
    .catch Landroid/os/RemoteException; {:try_start_22b .. :try_end_23c} :catch_25e
    .catch Ljava/lang/Exception; {:try_start_22b .. :try_end_23c} :catch_24e
    .catchall {:try_start_22b .. :try_end_23c} :catchall_23d

    .line 398
    goto :goto_277

    .line 466
    .end local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .end local v17    # "encrypting":Z
    .end local v19    # "finalOutput":Ljava/io/OutputStream;
    :catchall_23d
    move-exception v0

    move-object v1, v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_690

    .line 463
    :catch_24e
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_601

    .line 461
    :catch_25e
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_648

    .line 396
    .restart local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v17    # "encrypting":Z
    .restart local v19    # "finalOutput":Ljava/io/OutputStream;
    :catch_26e
    move-exception v0

    nop

    .line 397
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :try_start_270
    const-string v1, "BackupManagerService"

    const-string v2, "Unable to find shared-storage backup handler"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_277
    .catch Landroid/os/RemoteException; {:try_start_270 .. :try_end_277} :catch_25e
    .catch Ljava/lang/Exception; {:try_start_270 .. :try_end_277} :catch_24e
    .catchall {:try_start_270 .. :try_end_277} :catchall_23d

    .line 402
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_277
    :goto_277
    :try_start_277
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0
    :try_end_27b
    .catch Landroid/os/RemoteException; {:try_start_277 .. :try_end_27b} :catch_551
    .catch Ljava/lang/Exception; {:try_start_277 .. :try_end_27b} :catch_541
    .catchall {:try_start_277 .. :try_end_27b} :catchall_530

    .line 403
    .local v0, "N":I
    const/4 v1, 0x0

    move v4, v1

    .local v4, "i":I
    :goto_27d
    if-ge v4, v0, :cond_458

    .line 404
    :try_start_27f
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;
    :try_end_285
    .catch Landroid/os/RemoteException; {:try_start_27f .. :try_end_285} :catch_448
    .catch Ljava/lang/Exception; {:try_start_27f .. :try_end_285} :catch_438
    .catchall {:try_start_27f .. :try_end_285} :catchall_427

    move-object v3, v1

    .line 406
    :try_start_286
    const-string v1, "BackupManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "--- Performing full backup for package "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " ---"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    iget-object v1, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v2, "com.android.sharedstoragebackup"

    .line 410
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    move/from16 v20, v1

    .line 413
    .local v20, "isSharedStorage":Z
    new-instance v21, Lcom/android/server/backup/fullbackup/FullBackupEngine;

    iget-object v2, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    iget-boolean v10, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeApks:Z

    iget v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentOpToken:I
    :try_end_2b5
    .catch Landroid/os/RemoteException; {:try_start_286 .. :try_end_2b5} :catch_416
    .catch Ljava/lang/Exception; {:try_start_286 .. :try_end_2b5} :catch_405
    .catchall {:try_start_286 .. :try_end_2b5} :catchall_3f3

    move-object/from16 v22, v11

    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .local v22, "pm":Landroid/content/pm/PackageManager;
    :try_start_2b7
    iget-object v11, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mBackupEligibilityRules:Lcom/android/server/backup/utils/BackupEligibilityRules;

    move-object/from16 v23, v11

    new-instance v11, Lcom/android/server/backup/utils/BackupManagerMonitorEventSender;

    move/from16 v27, v0

    .end local v0    # "N":I
    .local v27, "N":I
    const/4 v0, 0x0

    invoke-direct {v11, v0}, Lcom/android/server/backup/utils/BackupManagerMonitorEventSender;-><init>(Landroid/app/backup/IBackupManagerMonitor;)V
    :try_end_2c3
    .catch Landroid/os/RemoteException; {:try_start_2b7 .. :try_end_2c3} :catch_3e2
    .catch Ljava/lang/Exception; {:try_start_2b7 .. :try_end_2c3} :catch_3d1
    .catchall {:try_start_2b7 .. :try_end_2c3} :catchall_3bf

    const/4 v0, 0x0

    const-wide v24, 0x7fffffffffffffffL

    const/16 v26, 0x0

    move/from16 v28, v1

    move-object/from16 v1, v21

    move-object/from16 v29, v3

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v29, "pkg":Landroid/content/pm/PackageInfo;
    move-object v3, v5

    move/from16 v30, v4

    .end local v4    # "i":I
    .local v30, "i":I
    move-object v4, v0

    move-object/from16 v31, v5

    .end local v5    # "out":Ljava/io/OutputStream;
    .local v31, "out":Ljava/io/OutputStream;
    move-object/from16 v5, v29

    move-object/from16 v32, v6

    .end local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .local v32, "headerbuf":Ljava/lang/StringBuilder;
    move v6, v10

    move-object/from16 v33, v7

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .local v33, "ofstream":Ljava/io/FileOutputStream;
    move-object/from16 v7, p0

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v34, "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v35, "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    move-wide/from16 v8, v24

    move/from16 v10, v28

    move-object/from16 v18, v22

    move-object/from16 v0, v23

    move-object/from16 v22, v11

    .end local v22    # "pm":Landroid/content/pm/PackageManager;
    .local v18, "pm":Landroid/content/pm/PackageManager;
    move/from16 v11, v26

    move-object/from16 v36, v12

    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .local v36, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    move-object v12, v0

    move-object/from16 v28, v13

    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .local v28, "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    move-object/from16 v13, v22

    :try_start_2f7
    invoke-direct/range {v1 .. v13}, Lcom/android/server/backup/fullbackup/FullBackupEngine;-><init>(Lcom/android/server/backup/UserBackupManagerService;Ljava/io/OutputStream;Lcom/android/server/backup/fullbackup/FullBackupPreflight;Landroid/content/pm/PackageInfo;ZLcom/android/server/backup/BackupRestoreTask;JIILcom/android/server/backup/utils/BackupEligibilityRules;Lcom/android/server/backup/utils/BackupManagerMonitorEventSender;)V
    :try_end_2fa
    .catch Landroid/os/RemoteException; {:try_start_2f7 .. :try_end_2fa} :catch_3b4
    .catch Ljava/lang/Exception; {:try_start_2f7 .. :try_end_2fa} :catch_3a9
    .catchall {:try_start_2f7 .. :try_end_2fa} :catchall_39d

    move-object/from16 v0, v21

    .line 426
    .local v0, "mBackupEngine":Lcom/android/server/backup/fullbackup/FullBackupEngine;
    if-eqz v20, :cond_323

    :try_start_2fe
    const-string v1, "Shared storage"
    :try_end_300
    .catch Landroid/os/RemoteException; {:try_start_2fe .. :try_end_300} :catch_319
    .catch Ljava/lang/Exception; {:try_start_2fe .. :try_end_300} :catch_30f
    .catchall {:try_start_2fe .. :try_end_300} :catchall_304

    move-object v2, v1

    move-object/from16 v1, v29

    goto :goto_327

    .line 466
    .end local v0    # "mBackupEngine":Lcom/android/server/backup/fullbackup/FullBackupEngine;
    .end local v17    # "encrypting":Z
    .end local v19    # "finalOutput":Ljava/io/OutputStream;
    .end local v20    # "isSharedStorage":Z
    .end local v27    # "N":I
    .end local v30    # "i":I
    .end local v32    # "headerbuf":Ljava/lang/StringBuilder;
    :catchall_304
    move-exception v0

    move-object v1, v0

    move-object/from16 v3, v29

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    const/4 v6, 0x1

    goto/16 :goto_690

    .line 463
    :catch_30f
    move-exception v0

    move-object/from16 v3, v29

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    const/4 v6, 0x1

    goto/16 :goto_601

    .line 461
    :catch_319
    move-exception v0

    move-object/from16 v3, v29

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    const/4 v6, 0x1

    goto/16 :goto_648

    .line 426
    .restart local v0    # "mBackupEngine":Lcom/android/server/backup/fullbackup/FullBackupEngine;
    .restart local v17    # "encrypting":Z
    .restart local v19    # "finalOutput":Ljava/io/OutputStream;
    .restart local v20    # "isSharedStorage":Z
    .restart local v27    # "N":I
    .restart local v30    # "i":I
    .restart local v32    # "headerbuf":Ljava/lang/StringBuilder;
    :cond_323
    move-object/from16 v1, v29

    .end local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .local v1, "pkg":Landroid/content/pm/PackageInfo;
    :try_start_325
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    :goto_327
    invoke-virtual {v14, v2}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendOnBackupPackage(Ljava/lang/String;)V

    .line 429
    iput-object v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mCurrentTarget:Landroid/content/pm/PackageInfo;

    .line 430
    invoke-virtual {v0}, Lcom/android/server/backup/fullbackup/FullBackupEngine;->backupOnePackage()I

    .line 434
    iget-boolean v2, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mIncludeObbs:Z
    :try_end_331
    .catch Landroid/os/RemoteException; {:try_start_325 .. :try_end_331} :catch_394
    .catch Ljava/lang/Exception; {:try_start_325 .. :try_end_331} :catch_38b
    .catchall {:try_start_325 .. :try_end_331} :catchall_381

    if-eqz v2, :cond_367

    if-nez v20, :cond_367

    .line 435
    move-object/from16 v2, v31

    move-object/from16 v5, v36

    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :try_start_339
    invoke-virtual {v5, v1, v2}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;->backupObbs(Landroid/content/pm/PackageInfo;Ljava/io/OutputStream;)Z

    move-result v3

    .line 436
    .local v3, "obbOkay":Z
    if-eqz v3, :cond_340

    goto :goto_36b

    .line 437
    :cond_340
    new-instance v4, Ljava/lang/RuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failure writing OBB stack for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v15    # "includeKeyValue":Ljava/lang/String;
    .end local v16    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;>;"
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local p0    # "this":Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;
    throw v4
    :try_end_357
    .catch Landroid/os/RemoteException; {:try_start_339 .. :try_end_357} :catch_362
    .catch Ljava/lang/Exception; {:try_start_339 .. :try_end_357} :catch_35d
    .catchall {:try_start_339 .. :try_end_357} :catchall_357

    .line 466
    .end local v0    # "mBackupEngine":Lcom/android/server/backup/fullbackup/FullBackupEngine;
    .end local v3    # "obbOkay":Z
    .end local v17    # "encrypting":Z
    .end local v19    # "finalOutput":Ljava/io/OutputStream;
    .end local v20    # "isSharedStorage":Z
    .end local v27    # "N":I
    .end local v30    # "i":I
    .end local v32    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v15    # "includeKeyValue":Ljava/lang/String;
    .restart local v16    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;>;"
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local p0    # "this":Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;
    :catchall_357
    move-exception v0

    move-object v3, v1

    const/4 v6, 0x1

    move-object v1, v0

    goto/16 :goto_690

    .line 463
    :catch_35d
    move-exception v0

    move-object v3, v1

    const/4 v6, 0x1

    goto/16 :goto_601

    .line 461
    :catch_362
    move-exception v0

    move-object v3, v1

    const/4 v6, 0x1

    goto/16 :goto_648

    .line 434
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v0    # "mBackupEngine":Lcom/android/server/backup/fullbackup/FullBackupEngine;
    .restart local v17    # "encrypting":Z
    .restart local v19    # "finalOutput":Ljava/io/OutputStream;
    .restart local v20    # "isSharedStorage":Z
    .restart local v27    # "N":I
    .restart local v30    # "i":I
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v32    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :cond_367
    move-object/from16 v2, v31

    move-object/from16 v5, v36

    .line 403
    .end local v0    # "mBackupEngine":Lcom/android/server/backup/fullbackup/FullBackupEngine;
    .end local v20    # "isSharedStorage":Z
    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :goto_36b
    add-int/lit8 v4, v30, 0x1

    move-object v3, v1

    move-object v12, v5

    move-object/from16 v11, v18

    move/from16 v0, v27

    move-object/from16 v13, v28

    move-object/from16 v6, v32

    move-object/from16 v7, v33

    move-object/from16 v8, v34

    move-object/from16 v9, v35

    const/4 v10, 0x1

    move-object v5, v2

    .end local v30    # "i":I
    .restart local v4    # "i":I
    goto/16 :goto_27d

    .line 466
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v4    # "i":I
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v17    # "encrypting":Z
    .end local v19    # "finalOutput":Ljava/io/OutputStream;
    .end local v27    # "N":I
    .end local v32    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :catchall_381
    move-exception v0

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    move-object v3, v1

    const/4 v6, 0x1

    move-object v1, v0

    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    goto/16 :goto_690

    .line 463
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :catch_38b
    move-exception v0

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    move-object v3, v1

    const/4 v6, 0x1

    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    goto/16 :goto_601

    .line 461
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :catch_394
    move-exception v0

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    move-object v3, v1

    const/4 v6, 0x1

    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    goto/16 :goto_648

    .line 466
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :catchall_39d
    move-exception v0

    move-object/from16 v1, v29

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    move-object v3, v1

    const/4 v6, 0x1

    move-object v1, v0

    .end local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    goto/16 :goto_690

    .line 463
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :catch_3a9
    move-exception v0

    move-object/from16 v1, v29

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    move-object v3, v1

    const/4 v6, 0x1

    .end local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    goto/16 :goto_601

    .line 461
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v31    # "out":Ljava/io/OutputStream;
    .restart local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    :catch_3b4
    move-exception v0

    move-object/from16 v1, v29

    move-object/from16 v2, v31

    move-object/from16 v5, v36

    move-object v3, v1

    const/4 v6, 0x1

    .end local v29    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v31    # "out":Ljava/io/OutputStream;
    .end local v36    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    goto/16 :goto_648

    .line 466
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v3, "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v22    # "pm":Landroid/content/pm/PackageManager;
    :catchall_3bf
    move-exception v0

    move-object v1, v3

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object v5, v12

    move-object/from16 v28, v13

    move-object/from16 v18, v22

    const/4 v6, 0x1

    move-object v1, v0

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v22    # "pm":Landroid/content/pm/PackageManager;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_690

    .line 463
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v22    # "pm":Landroid/content/pm/PackageManager;
    :catch_3d1
    move-exception v0

    move-object v1, v3

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object v5, v12

    move-object/from16 v28, v13

    move-object/from16 v18, v22

    const/4 v6, 0x1

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v22    # "pm":Landroid/content/pm/PackageManager;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_601

    .line 461
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v22    # "pm":Landroid/content/pm/PackageManager;
    :catch_3e2
    move-exception v0

    move-object v1, v3

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object v5, v12

    move-object/from16 v28, v13

    move-object/from16 v18, v22

    const/4 v6, 0x1

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v22    # "pm":Landroid/content/pm/PackageManager;
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_648

    .line 466
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catchall_3f3
    move-exception v0

    move-object v1, v3

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    const/4 v6, 0x1

    move-object v1, v0

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_690

    .line 463
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catch_405
    move-exception v0

    move-object v1, v3

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    const/4 v6, 0x1

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_601

    .line 461
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catch_416
    move-exception v0

    move-object v1, v3

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    const/4 v6, 0x1

    .end local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_648

    .line 466
    .end local v1    # "pkg":Landroid/content/pm/PackageInfo;
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v3    # "pkg":Landroid/content/pm/PackageInfo;
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catchall_427
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    move-object v1, v0

    const/4 v6, 0x1

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    :goto_436
    goto/16 :goto_690

    .line 463
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catch_438
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    const/4 v6, 0x1

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    :goto_446
    goto/16 :goto_601

    .line 461
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catch_448
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    const/4 v6, 0x1

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    :goto_456
    goto/16 :goto_648

    .line 403
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v0, "N":I
    .restart local v4    # "i":I
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v17    # "encrypting":Z
    .restart local v19    # "finalOutput":Ljava/io/OutputStream;
    :cond_458
    move/from16 v27, v0

    move/from16 v30, v4

    move-object v2, v5

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    .line 442
    .end local v0    # "N":I
    .end local v4    # "i":I
    .end local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v2    # "out":Ljava/io/OutputStream;
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v27    # "N":I
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v32    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    :try_start_46a
    iget-boolean v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mKeyValue:Z
    :try_end_46c
    .catch Landroid/os/RemoteException; {:try_start_46a .. :try_end_46c} :catch_4ce
    .catch Ljava/lang/Exception; {:try_start_46a .. :try_end_46c} :catch_4ca
    .catchall {:try_start_46a .. :try_end_46c} :catchall_52b

    if-eqz v0, :cond_4d2

    .line 443
    :try_start_46e
    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_472
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 445
    .local v1, "keyValuePackage":Landroid/content/pm/PackageInfo;
    const-string v4, "BackupManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "--- Performing key-value backup for package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ---"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    new-instance v4, Lcom/android/server/backup/KeyValueAdbBackupEngine;

    iget-object v6, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    iget-object v7, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    .line 451
    invoke-virtual {v7}, Lcom/android/server/backup/UserBackupManagerService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v24

    iget-object v7, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    .line 452
    invoke-virtual {v7}, Lcom/android/server/backup/UserBackupManagerService;->getBaseStateDir()Ljava/io/File;

    move-result-object v25

    iget-object v7, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    .line 453
    invoke-virtual {v7}, Lcom/android/server/backup/UserBackupManagerService;->getDataDir()Ljava/io/File;

    move-result-object v26

    move-object/from16 v20, v4

    move-object/from16 v21, v2

    move-object/from16 v22, v1

    move-object/from16 v23, v6

    invoke-direct/range {v20 .. v26}, Lcom/android/server/backup/KeyValueAdbBackupEngine;-><init>(Ljava/io/OutputStream;Landroid/content/pm/PackageInfo;Lcom/android/server/backup/UserBackupManagerService;Landroid/content/pm/PackageManager;Ljava/io/File;Ljava/io/File;)V

    .line 454
    .local v4, "kvBackupEngine":Lcom/android/server/backup/KeyValueAdbBackupEngine;
    iget-object v6, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v14, v6}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendOnBackupPackage(Ljava/lang/String;)V

    .line 455
    invoke-virtual {v4}, Lcom/android/server/backup/KeyValueAdbBackupEngine;->backupOnePackage()V
    :try_end_4c4
    .catch Landroid/os/RemoteException; {:try_start_46e .. :try_end_4c4} :catch_4ce
    .catch Ljava/lang/Exception; {:try_start_46e .. :try_end_4c4} :catch_4ca
    .catchall {:try_start_46e .. :try_end_4c4} :catchall_4c5

    .line 456
    .end local v1    # "keyValuePackage":Landroid/content/pm/PackageInfo;
    .end local v4    # "kvBackupEngine":Lcom/android/server/backup/KeyValueAdbBackupEngine;
    goto :goto_472

    .line 466
    .end local v17    # "encrypting":Z
    .end local v19    # "finalOutput":Ljava/io/OutputStream;
    .end local v27    # "N":I
    .end local v32    # "headerbuf":Ljava/lang/StringBuilder;
    :catchall_4c5
    move-exception v0

    move-object v1, v0

    const/4 v6, 0x1

    goto/16 :goto_690

    .line 463
    :catch_4ca
    move-exception v0

    const/4 v6, 0x1

    goto/16 :goto_601

    .line 461
    :catch_4ce
    move-exception v0

    const/4 v6, 0x1

    goto/16 :goto_648

    .line 460
    .restart local v17    # "encrypting":Z
    .restart local v19    # "finalOutput":Ljava/io/OutputStream;
    .restart local v27    # "N":I
    .restart local v32    # "headerbuf":Ljava/lang/StringBuilder;
    :cond_4d2
    :try_start_4d2
    invoke-direct {v14, v2}, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->finalizeBackup(Ljava/io/OutputStream;)V
    :try_end_4d5
    .catch Landroid/os/RemoteException; {:try_start_4d2 .. :try_end_4d5} :catch_4ce
    .catch Ljava/lang/Exception; {:try_start_4d2 .. :try_end_4d5} :catch_4ca
    .catchall {:try_start_4d2 .. :try_end_4d5} :catchall_52b

    .line 467
    .end local v17    # "encrypting":Z
    .end local v19    # "finalOutput":Ljava/io/OutputStream;
    .end local v27    # "N":I
    .end local v32    # "headerbuf":Ljava/lang/StringBuilder;
    if-eqz v2, :cond_4e0

    .line 468
    :try_start_4d7
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 469
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_4e0

    .line 472
    :catch_4de
    move-exception v0

    goto :goto_4e6

    .line 471
    :cond_4e0
    :goto_4e0
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4e5
    .catch Ljava/io/IOException; {:try_start_4d7 .. :try_end_4e5} :catch_4de

    .line 474
    goto :goto_501

    .line 472
    :goto_4e6
    nop

    .line 473
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "BackupManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IO error closing adb backup file: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    .end local v0    # "e":Ljava/io/IOException;
    :goto_501
    iget-object v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v1

    .line 476
    :try_start_504
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 478
    monitor-exit v1
    :try_end_510
    .catchall {:try_start_504 .. :try_end_510} :catchall_528

    .line 479
    :goto_510
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendEndBackup()V

    .line 480
    invoke-virtual {v5}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;->tearDown()V

    .line 482
    const-string v0, "BackupManagerService"

    const-string v1, "Full backup pass complete."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService;->getWakelock()Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;->release()V

    .line 485
    goto/16 :goto_68c

    .line 478
    :catchall_528
    move-exception v0

    :try_start_529
    monitor-exit v1
    :try_end_52a
    .catchall {:try_start_529 .. :try_end_52a} :catchall_528

    throw v0

    .line 466
    :catchall_52b
    move-exception v0

    const/4 v6, 0x1

    move-object v1, v0

    goto/16 :goto_690

    .end local v2    # "out":Ljava/io/OutputStream;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v5, "out":Ljava/io/OutputStream;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catchall_530
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    move-object v1, v0

    goto/16 :goto_436

    .line 463
    :catch_541
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_446

    .line 461
    :catch_551
    move-exception v0

    move-object v2, v5

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    goto/16 :goto_456

    .line 466
    .end local v5    # "out":Ljava/io/OutputStream;
    .restart local v2    # "out":Ljava/io/OutputStream;
    :catchall_561
    move-exception v0

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    move-object v1, v0

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .local v5, "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto/16 :goto_690

    .line 384
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .local v4, "finalOutput":Ljava/io/OutputStream;
    .restart local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v17    # "encrypting":Z
    :catch_571
    move-exception v0

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    .end local v6    # "headerbuf":Ljava/lang/StringBuilder;
    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v32    # "headerbuf":Ljava/lang/StringBuilder;
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    :goto_580
    move-object v1, v0

    .line 386
    .local v1, "e":Ljava/lang/Exception;
    :try_start_581
    const-string v0, "BackupManagerService"

    const-string v7, "Unable to emit archive header"

    invoke-static {v0, v7, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_588
    .catch Landroid/os/RemoteException; {:try_start_581 .. :try_end_588} :catch_5e2
    .catch Ljava/lang/Exception; {:try_start_581 .. :try_end_588} :catch_5e0
    .catchall {:try_start_581 .. :try_end_588} :catchall_5dc

    .line 467
    if-eqz v2, :cond_593

    .line 468
    :try_start_58a
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 469
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_593

    .line 472
    :catch_591
    move-exception v0

    goto :goto_599

    .line 471
    :cond_593
    :goto_593
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_598
    .catch Ljava/io/IOException; {:try_start_58a .. :try_end_598} :catch_591

    .line 474
    goto :goto_5b4

    .line 472
    :goto_599
    nop

    .line 473
    .restart local v0    # "e":Ljava/io/IOException;
    const-string v7, "BackupManagerService"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "IO error closing adb backup file: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    .end local v0    # "e":Ljava/io/IOException;
    :goto_5b4
    iget-object v7, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v7

    .line 476
    :try_start_5b7
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 478
    monitor-exit v7
    :try_end_5c2
    .catchall {:try_start_5b7 .. :try_end_5c2} :catchall_5d9

    .line 479
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendEndBackup()V

    .line 480
    invoke-virtual {v5}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;->tearDown()V

    .line 482
    const-string v0, "BackupManagerService"

    const-string v6, "Full backup pass complete."

    invoke-static {v0, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService;->getWakelock()Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;->release()V

    .line 387
    return-void

    .line 478
    :catchall_5d9
    move-exception v0

    :try_start_5da
    monitor-exit v7
    :try_end_5db
    .catchall {:try_start_5da .. :try_end_5db} :catchall_5d9

    throw v0

    .line 466
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v4    # "finalOutput":Ljava/io/OutputStream;
    .end local v17    # "encrypting":Z
    .end local v32    # "headerbuf":Ljava/lang/StringBuilder;
    :catchall_5dc
    move-exception v0

    move-object v1, v0

    goto/16 :goto_690

    .line 463
    :catch_5e0
    move-exception v0

    goto :goto_601

    .line 461
    :catch_5e2
    move-exception v0

    goto/16 :goto_648

    .line 463
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catch_5e5
    move-exception v0

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto :goto_601

    .line 461
    .end local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v18    # "pm":Landroid/content/pm/PackageManager;
    .end local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .end local v33    # "ofstream":Ljava/io/FileOutputStream;
    .end local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v7    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v11    # "pm":Landroid/content/pm/PackageManager;
    .restart local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    :catch_5f3
    move-exception v0

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move v6, v10

    move-object/from16 v18, v11

    move-object v5, v12

    move-object/from16 v28, v13

    .end local v7    # "ofstream":Ljava/io/FileOutputStream;
    .end local v8    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v9    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .end local v11    # "pm":Landroid/content/pm/PackageManager;
    .end local v12    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .end local v13    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v5    # "obbConnection":Lcom/android/server/backup/fullbackup/FullBackupObbConnection;
    .restart local v18    # "pm":Landroid/content/pm/PackageManager;
    .restart local v28    # "packagesToBackup":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Landroid/content/pm/PackageInfo;>;"
    .restart local v33    # "ofstream":Ljava/io/FileOutputStream;
    .restart local v34    # "keyValueBackupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    .restart local v35    # "backupQueue":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/PackageInfo;>;"
    goto :goto_648

    .line 463
    :goto_601
    nop

    .line 464
    .local v0, "e":Ljava/lang/Exception;
    :try_start_602
    const-string v1, "BackupManagerService"

    const-string v4, "Internal exception during full backup"

    invoke-static {v1, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_609
    .catchall {:try_start_602 .. :try_end_609} :catchall_5dc

    .line 467
    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v2, :cond_614

    .line 468
    :try_start_60b
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 469
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_614

    .line 472
    :catch_612
    move-exception v0

    goto :goto_61a

    .line 471
    :cond_614
    :goto_614
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_619
    .catch Ljava/io/IOException; {:try_start_60b .. :try_end_619} :catch_612

    .line 474
    goto :goto_635

    .line 472
    :goto_61a
    nop

    .line 473
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "BackupManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IO error closing adb backup file: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    .end local v0    # "e":Ljava/io/IOException;
    :goto_635
    iget-object v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v1

    .line 476
    :try_start_638
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 478
    monitor-exit v1

    goto/16 :goto_510

    :catchall_645
    move-exception v0

    monitor-exit v1
    :try_end_647
    .catchall {:try_start_638 .. :try_end_647} :catchall_645

    throw v0

    .line 461
    :goto_648
    nop

    .line 462
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_649
    const-string v1, "BackupManagerService"

    const-string v4, "App died during full backup"

    invoke-static {v1, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_650
    .catchall {:try_start_649 .. :try_end_650} :catchall_5dc

    .line 467
    .end local v0    # "e":Landroid/os/RemoteException;
    if-eqz v2, :cond_65b

    .line 468
    :try_start_652
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 469
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_65b

    .line 472
    :catch_659
    move-exception v0

    goto :goto_661

    .line 471
    :cond_65b
    :goto_65b
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_660
    .catch Ljava/io/IOException; {:try_start_652 .. :try_end_660} :catch_659

    .line 474
    goto :goto_67c

    .line 472
    :goto_661
    nop

    .line 473
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "BackupManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IO error closing adb backup file: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    .end local v0    # "e":Ljava/io/IOException;
    :goto_67c
    iget-object v1, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v1

    .line 476
    :try_start_67f
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 478
    monitor-exit v1

    goto/16 :goto_510

    .line 486
    :goto_68c
    return-void

    .line 478
    :catchall_68d
    move-exception v0

    monitor-exit v1
    :try_end_68f
    .catchall {:try_start_67f .. :try_end_68f} :catchall_68d

    throw v0

    .line 467
    :goto_690
    if-eqz v2, :cond_69b

    .line 468
    :try_start_692
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 469
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_69b

    .line 472
    :catch_699
    move-exception v0

    goto :goto_6a1

    .line 471
    :cond_69b
    :goto_69b
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mOutputFile:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6a0
    .catch Ljava/io/IOException; {:try_start_692 .. :try_end_6a0} :catch_699

    .line 474
    goto :goto_6bc

    .line 472
    :goto_6a1
    nop

    .line 473
    .restart local v0    # "e":Ljava/io/IOException;
    const-string v4, "BackupManagerService"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "IO error closing adb backup file: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    .end local v0    # "e":Ljava/io/IOException;
    :goto_6bc
    iget-object v4, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v4

    .line 476
    :try_start_6bf
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mLatch:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 478
    monitor-exit v4
    :try_end_6ca
    .catchall {:try_start_6bf .. :try_end_6ca} :catchall_6e1

    .line 479
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/backup/fullbackup/FullBackupTask;->sendEndBackup()V

    .line 480
    invoke-virtual {v5}, Lcom/android/server/backup/fullbackup/FullBackupObbConnection;->tearDown()V

    .line 482
    const-string v0, "BackupManagerService"

    const-string v4, "Full backup pass complete."

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    iget-object v0, v14, Lcom/android/server/backup/fullbackup/PerformAdbBackupTask;->mUserBackupManagerService:Lcom/android/server/backup/UserBackupManagerService;

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService;->getWakelock()Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/backup/UserBackupManagerService$BackupWakeLock;->release()V

    .line 485
    throw v1

    .line 478
    :catchall_6e1
    move-exception v0

    :try_start_6e2
    monitor-exit v4
    :try_end_6e3
    .catchall {:try_start_6e2 .. :try_end_6e3} :catchall_6e1

    throw v0
.end method
