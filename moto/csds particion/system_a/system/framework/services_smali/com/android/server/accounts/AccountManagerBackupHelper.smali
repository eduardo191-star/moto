.class public final Lcom/android/server/accounts/AccountManagerBackupHelper;
.super Ljava/lang/Object;
.source "AccountManagerBackupHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;,
        Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;,
        Lcom/android/server/accounts/AccountManagerBackupHelper$CancelRestoreCommand;
    }
.end annotation


# static fields
.field private static final ATTR_ACCOUNT_SHA_256:Ljava/lang/String; = "account-sha-256"

.field private static final ATTR_DIGEST:Ljava/lang/String; = "digest"

.field private static final ATTR_PACKAGE:Ljava/lang/String; = "package"

.field private static final PENDING_RESTORE_TIMEOUT_MILLIS:J = 0x36ee80L

.field private static final TAG:Ljava/lang/String; = "AccountManagerBackupHelper"

.field private static final TAG_PERMISSION:Ljava/lang/String; = "permission"

.field private static final TAG_PERMISSIONS:Ljava/lang/String; = "permissions"


# instance fields
.field private final mAccountManagerInternal:Landroid/accounts/AccountManagerInternal;

.field private final mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

.field private final mLock:Ljava/lang/Object;

.field private mRestoreCancelCommand:Ljava/lang/Runnable;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mRestorePackageMonitor:Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mRestorePendingAppPermissions:Ljava/util/List;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmAccountManagerInternal(Lcom/android/server/accounts/AccountManagerBackupHelper;)Landroid/accounts/AccountManagerInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerInternal:Landroid/accounts/AccountManagerInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAccountManagerService(Lcom/android/server/accounts/AccountManagerBackupHelper;)Lcom/android/server/accounts/AccountManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/accounts/AccountManagerBackupHelper;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRestoreCancelCommand(Lcom/android/server/accounts/AccountManagerBackupHelper;)Ljava/lang/Runnable;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestoreCancelCommand:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRestorePackageMonitor(Lcom/android/server/accounts/AccountManagerBackupHelper;)Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePackageMonitor:Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRestorePendingAppPermissions(Lcom/android/server/accounts/AccountManagerBackupHelper;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePendingAppPermissions:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmRestoreCancelCommand(Lcom/android/server/accounts/AccountManagerBackupHelper;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestoreCancelCommand:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRestorePackageMonitor(Lcom/android/server/accounts/AccountManagerBackupHelper;Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePackageMonitor:Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRestorePendingAppPermissions(Lcom/android/server/accounts/AccountManagerBackupHelper;Ljava/util/List;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePendingAppPermissions:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/accounts/AccountManagerService;Landroid/accounts/AccountManagerInternal;)V
    .registers 4
    .param p1, "accountManagerService"    # Lcom/android/server/accounts/AccountManagerService;
    .param p2, "accountManagerInternal"    # Landroid/accounts/AccountManagerInternal;

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mLock:Ljava/lang/Object;

    .line 79
    iput-object p1, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    .line 80
    iput-object p2, p0, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerInternal:Landroid/accounts/AccountManagerInternal;

    .line 81
    return-void
.end method


# virtual methods
.method public backupAccountAccessPermissions(I)[B
    .registers 22
    .param p1, "userId"    # I

    .line 151
    move-object/from16 v1, p0

    move/from16 v2, p1

    iget-object v0, v1, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    .line 152
    invoke-virtual {v0, v2}, Lcom/android/server/accounts/AccountManagerService;->getUserAccounts(I)Lcom/android/server/accounts/AccountManagerService$UserAccounts;

    move-result-object v3

    .line 153
    .local v3, "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    iget-object v4, v3, Lcom/android/server/accounts/AccountManagerService$UserAccounts;->dbLock:Ljava/lang/Object;

    monitor-enter v4

    .line 154
    :try_start_d
    iget-object v5, v3, Lcom/android/server/accounts/AccountManagerService$UserAccounts;->cacheLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_13e

    .line 155
    :try_start_10
    iget-object v0, v3, Lcom/android/server/accounts/AccountManagerService$UserAccounts;->accountsDb:Lcom/android/server/accounts/AccountsDb;

    .line 156
    invoke-virtual {v0}, Lcom/android/server/accounts/AccountsDb;->findAllAccountGrants()Ljava/util/List;

    move-result-object v0

    move-object v6, v0

    .line 157
    .local v6, "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_10 .. :try_end_1b} :catchall_101

    const/4 v7, 0x0

    if-eqz v0, :cond_2b

    .line 158
    :try_start_1e
    monitor-exit v5
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_26

    :try_start_1f
    monitor-exit v4
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_21

    return-object v7

    .line 209
    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catchall_21
    move-exception v0

    move-object/from16 v17, v3

    goto/16 :goto_141

    .line 208
    :catchall_26
    move-exception v0

    move-object/from16 v17, v3

    goto/16 :goto_13c

    .line 161
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :cond_2b
    :try_start_2b
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v8, v0

    .line 162
    .local v8, "dataStream":Ljava/io/ByteArrayOutputStream;
    invoke-static {}, Landroid/util/Xml;->newFastSerializer()Lcom/android/modules/utils/TypedXmlSerializer;

    move-result-object v0

    move-object v9, v0

    .line 163
    .local v9, "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v9, v8, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 164
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v9, v7, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 165
    const-string/jumbo v0, "permissions"

    invoke-interface {v9, v7, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 167
    iget-object v0, v1, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    iget-object v0, v0, Lcom/android/server/accounts/AccountManagerService;->mContext:Landroid/content/Context;

    .line 168
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    move-object v10, v0

    .line 169
    .local v10, "packageManager":Landroid/content/pm/PackageManager;
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_116

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    move-object v12, v0

    .line 170
    .local v12, "grant":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v0, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    move-object v13, v0

    .line 171
    .local v13, "accountName":Ljava/lang/String;
    iget-object v0, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v14, v0

    .line 173
    .local v14, "uid":I
    invoke-virtual {v10, v14}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 174
    .local v15, "packageNames":[Ljava/lang/String;
    if-nez v15, :cond_7d

    .line 175
    goto :goto_5a

    .line 178
    :cond_7d
    array-length v7, v15

    const/4 v0, 0x0

    move v1, v0

    :goto_80
    if-ge v1, v7, :cond_10b

    aget-object v0, v15, v1
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_84} :catch_105
    .catchall {:try_start_2b .. :try_end_84} :catchall_101

    move-object/from16 v16, v0

    .line 181
    .local v16, "packageName":Ljava/lang/String;
    const/16 v0, 0x40

    move-object/from16 v17, v3

    move-object/from16 v3, v16

    .end local v16    # "packageName":Ljava/lang/String;
    .local v3, "packageName":Ljava/lang/String;
    .local v17, "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    :try_start_8c
    invoke-virtual {v10, v3, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v0
    :try_end_90
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8c .. :try_end_90} :catch_d8
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_90} :catch_cc
    .catchall {:try_start_8c .. :try_end_90} :catchall_c6

    .line 187
    .local v0, "packageInfo":Landroid/content/pm/PackageInfo;
    nop

    .line 188
    :try_start_91
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    invoke-static {v2}, Landroid/util/PackageUtils;->computeSignaturesSha256Digest([Landroid/content/pm/Signature;)Ljava/lang/String;

    move-result-object v2

    .line 190
    .local v2, "digest":Ljava/lang/String;
    if-eqz v2, :cond_d1

    .line 191
    move-object/from16 v16, v0

    .end local v0    # "packageInfo":Landroid/content/pm/PackageInfo;
    .local v16, "packageInfo":Landroid/content/pm/PackageInfo;
    const-string/jumbo v0, "permission"
    :try_end_9e
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_9e} :catch_cc
    .catchall {:try_start_91 .. :try_end_9e} :catchall_c6

    move-object/from16 v18, v6

    const/4 v6, 0x0

    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .local v18, "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :try_start_a1
    invoke-interface {v9, v6, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 192
    const-string v0, "account-sha-256"

    .line 193
    invoke-virtual {v13}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-static {v6}, Landroid/util/PackageUtils;->computeSha256Digest([B)Ljava/lang/String;

    move-result-object v6

    .line 192
    move/from16 v19, v7

    const/4 v7, 0x0

    invoke-interface {v9, v7, v0, v6}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 194
    const-string/jumbo v0, "package"

    invoke-interface {v9, v7, v0, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 195
    const-string v0, "digest"

    invoke-interface {v9, v7, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 196
    const-string/jumbo v0, "permission"

    invoke-interface {v9, v7, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_f6

    .line 208
    .end local v2    # "digest":Ljava/lang/String;
    .end local v3    # "packageName":Ljava/lang/String;
    .end local v8    # "dataStream":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .end local v10    # "packageManager":Landroid/content/pm/PackageManager;
    .end local v12    # "grant":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v13    # "accountName":Ljava/lang/String;
    .end local v14    # "uid":I
    .end local v15    # "packageNames":[Ljava/lang/String;
    .end local v16    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catchall_c6
    move-exception v0

    goto/16 :goto_13c

    .line 204
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catch_c9
    move-exception v0

    goto/16 :goto_130

    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catch_cc
    move-exception v0

    move-object/from16 v18, v6

    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    goto/16 :goto_130

    .line 190
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v0    # "packageInfo":Landroid/content/pm/PackageInfo;
    .restart local v2    # "digest":Ljava/lang/String;
    .restart local v3    # "packageName":Ljava/lang/String;
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v8    # "dataStream":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .restart local v10    # "packageManager":Landroid/content/pm/PackageManager;
    .restart local v12    # "grant":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v13    # "accountName":Ljava/lang/String;
    .restart local v14    # "uid":I
    .restart local v15    # "packageNames":[Ljava/lang/String;
    :cond_d1
    move-object/from16 v16, v0

    move-object/from16 v18, v6

    move/from16 v19, v7

    .end local v0    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v16    # "packageInfo":Landroid/content/pm/PackageInfo;
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    goto :goto_f6

    .line 183
    .end local v2    # "digest":Ljava/lang/String;
    .end local v16    # "packageInfo":Landroid/content/pm/PackageInfo;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catch_d8
    move-exception v0

    move-object/from16 v18, v6

    move/from16 v19, v7

    move-object v2, v0

    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    move-object v0, v2

    .line 184
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "AccountManagerBackupHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipping backup of account access grant for non-existing package: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    nop

    .line 178
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .end local v3    # "packageName":Ljava/lang/String;
    :goto_f6
    add-int/lit8 v1, v1, 0x1

    move/from16 v2, p1

    move-object/from16 v3, v17

    move-object/from16 v6, v18

    move/from16 v7, v19

    goto :goto_80

    .line 208
    .end local v8    # "dataStream":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .end local v10    # "packageManager":Landroid/content/pm/PackageManager;
    .end local v12    # "grant":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v13    # "accountName":Ljava/lang/String;
    .end local v14    # "uid":I
    .end local v15    # "packageNames":[Ljava/lang/String;
    .end local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .local v3, "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    :catchall_101
    move-exception v0

    move-object/from16 v17, v3

    .end local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    goto :goto_13c

    .line 204
    .end local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catch_105
    move-exception v0

    move-object/from16 v17, v3

    move-object/from16 v18, v6

    .end local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    goto :goto_130

    .line 178
    .end local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v8    # "dataStream":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .restart local v10    # "packageManager":Landroid/content/pm/PackageManager;
    .restart local v12    # "grant":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v13    # "accountName":Ljava/lang/String;
    .restart local v14    # "uid":I
    .restart local v15    # "packageNames":[Ljava/lang/String;
    :cond_10b
    move-object/from16 v17, v3

    move-object/from16 v18, v6

    .line 199
    .end local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .end local v12    # "grant":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v13    # "accountName":Ljava/lang/String;
    .end local v14    # "uid":I
    .end local v15    # "packageNames":[Ljava/lang/String;
    .restart local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    move-object/from16 v1, p0

    move/from16 v2, p1

    const/4 v7, 0x0

    goto/16 :goto_5a

    .line 200
    .end local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :cond_116
    move-object/from16 v17, v3

    move-object/from16 v18, v6

    .end local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local v6    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    .restart local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    const-string/jumbo v0, "permissions"

    const/4 v1, 0x0

    invoke-interface {v9, v1, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 201
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlSerializer;->endDocument()V

    .line 202
    invoke-interface {v9}, Lcom/android/modules/utils/TypedXmlSerializer;->flush()V

    .line 203
    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_12b
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_12b} :catch_c9
    .catchall {:try_start_a1 .. :try_end_12b} :catchall_c6

    :try_start_12b
    monitor-exit v5
    :try_end_12c
    .catchall {:try_start_12b .. :try_end_12c} :catchall_c6

    :try_start_12c
    monitor-exit v4
    :try_end_12d
    .catchall {:try_start_12c .. :try_end_12d} :catchall_12e

    return-object v0

    .line 209
    .end local v8    # "dataStream":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "serializer":Lcom/android/modules/utils/TypedXmlSerializer;
    .end local v10    # "packageManager":Landroid/content/pm/PackageManager;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :catchall_12e
    move-exception v0

    goto :goto_141

    .line 204
    .restart local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :goto_130
    nop

    .line 205
    .local v0, "e":Ljava/io/IOException;
    :try_start_131
    const-string v1, "AccountManagerBackupHelper"

    const-string v2, "Error backing up account access grants"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    monitor-exit v5
    :try_end_139
    .catchall {:try_start_131 .. :try_end_139} :catchall_c6

    :try_start_139
    monitor-exit v4
    :try_end_13a
    .catchall {:try_start_139 .. :try_end_13a} :catchall_12e

    const/4 v1, 0x0

    return-object v1

    .line 208
    .end local v0    # "e":Ljava/io/IOException;
    .end local v18    # "allAccountGrants":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;>;"
    :goto_13c
    :try_start_13c
    monitor-exit v5
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_c6

    .end local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .end local p0    # "this":Lcom/android/server/accounts/AccountManagerBackupHelper;
    .end local p1    # "userId":I
    :try_start_13d
    throw v0

    .line 209
    .restart local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local p0    # "this":Lcom/android/server/accounts/AccountManagerBackupHelper;
    .restart local p1    # "userId":I
    :catchall_13e
    move-exception v0

    move-object/from16 v17, v3

    .end local v3    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    .restart local v17    # "accounts":Lcom/android/server/accounts/AccountManagerService$UserAccounts;
    :goto_141
    monitor-exit v4
    :try_end_142
    .catchall {:try_start_13d .. :try_end_142} :catchall_12e

    throw v0
.end method

.method public restoreAccountAccessPermissions([BI)V
    .registers 19
    .param p1, "data"    # [B
    .param p2, "userId"    # I

    .line 214
    move-object/from16 v7, p0

    :try_start_2
    new-instance v0, Ljava/io/ByteArrayInputStream;
    :try_end_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_4} :catch_ea
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_4} :catch_ea

    move-object/from16 v8, p1

    :try_start_6
    invoke-direct {v0, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v9, v0

    .line 215
    .local v9, "dataStream":Ljava/io/ByteArrayInputStream;
    invoke-static {}, Landroid/util/Xml;->newFastPullParser()Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v0

    move-object v10, v0

    .line 216
    .local v10, "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v10, v9, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 217
    iget-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    iget-object v0, v0, Lcom/android/server/accounts/AccountManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    move-object v11, v0

    .line 219
    .local v11, "packageManager":Landroid/content/pm/PackageManager;
    invoke-interface {v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v0

    move v12, v0

    .line 220
    .local v12, "permissionsOuterDepth":I
    :goto_26
    invoke-static {v10, v12}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    const/4 v13, 0x0

    if-eqz v0, :cond_d4

    .line 221
    const-string/jumbo v0, "permissions"

    invoke-interface {v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 222
    goto :goto_26

    .line 224
    :cond_3b
    invoke-interface {v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v0

    move v14, v0

    .line 225
    .local v14, "permissionOuterDepth":I
    :goto_40
    invoke-static {v10, v14}, Lcom/android/internal/util/XmlUtils;->nextElementWithin(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 226
    const-string/jumbo v0, "permission"

    invoke-interface {v10}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    .line 227
    goto :goto_40

    .line 229
    :cond_54
    const-string v0, "account-sha-256"

    invoke-interface {v10, v13, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 230
    .local v3, "accountDigest":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 231
    invoke-static {v10}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_67

    .line 266
    .end local v3    # "accountDigest":Ljava/lang/String;
    .end local v9    # "dataStream":Ljava/io/ByteArrayInputStream;
    .end local v10    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v11    # "packageManager":Landroid/content/pm/PackageManager;
    .end local v12    # "permissionsOuterDepth":I
    .end local v14    # "permissionOuterDepth":I
    :catch_64
    move-exception v0

    goto/16 :goto_ed

    .line 233
    .restart local v3    # "accountDigest":Ljava/lang/String;
    .restart local v9    # "dataStream":Ljava/io/ByteArrayInputStream;
    .restart local v10    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .restart local v11    # "packageManager":Landroid/content/pm/PackageManager;
    .restart local v12    # "permissionsOuterDepth":I
    .restart local v14    # "permissionOuterDepth":I
    :cond_67
    :goto_67
    const-string/jumbo v0, "package"

    invoke-interface {v10, v13, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 234
    .local v4, "packageName":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 235
    invoke-static {v10}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 237
    :cond_77
    const-string v0, "digest"

    invoke-interface {v10, v13, v0}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 238
    .local v5, "digest":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 239
    invoke-static {v10}, Lcom/android/internal/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 242
    :cond_86
    new-instance v0, Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;

    move-object v1, v0

    move-object/from16 v2, p0

    move/from16 v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;-><init>(Lcom/android/server/accounts/AccountManagerBackupHelper;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    move-object v1, v0

    .line 245
    .local v1, "pendingAppPermission":Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;
    invoke-virtual {v1, v11}, Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;->apply(Landroid/content/pm/PackageManager;)Z

    move-result v0

    if-nez v0, :cond_ce

    .line 246
    iget-object v2, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_9a} :catch_64
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9a} :catch_64

    .line 248
    :try_start_9a
    iget-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePackageMonitor:Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;

    if-nez v0, :cond_ba

    .line 249
    new-instance v0, Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;

    invoke-direct {v0, v7, v13}, Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;-><init>(Lcom/android/server/accounts/AccountManagerBackupHelper;Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor-IA;)V

    iput-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePackageMonitor:Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;

    .line 250
    iget-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePackageMonitor:Lcom/android/server/accounts/AccountManagerBackupHelper$RestorePackageMonitor;

    iget-object v6, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    iget-object v6, v6, Lcom/android/server/accounts/AccountManagerService;->mContext:Landroid/content/Context;

    iget-object v15, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    iget-object v15, v15, Lcom/android/server/accounts/AccountManagerService;->mHandler:Lcom/android/server/accounts/AccountManagerService$MessageHandler;

    .line 251
    invoke-virtual {v15}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v15

    .line 250
    const/4 v13, 0x1

    invoke-virtual {v0, v6, v15, v13}, Lcom/android/internal/content/PackageMonitor;->register(Landroid/content/Context;Landroid/os/Looper;Z)V

    goto :goto_ba

    .line 257
    :catchall_b8
    move-exception v0

    goto :goto_cc

    .line 253
    :cond_ba
    :goto_ba
    iget-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePendingAppPermissions:Ljava/util/List;

    if-nez v0, :cond_c5

    .line 254
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePendingAppPermissions:Ljava/util/List;

    .line 256
    :cond_c5
    iget-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestorePendingAppPermissions:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    monitor-exit v2

    goto :goto_ce

    :goto_cc
    monitor-exit v2
    :try_end_cd
    .catchall {:try_start_9a .. :try_end_cd} :catchall_b8

    .end local p0    # "this":Lcom/android/server/accounts/AccountManagerBackupHelper;
    .end local p1    # "data":[B
    .end local p2    # "userId":I
    :try_start_cd
    throw v0

    .line 259
    .end local v1    # "pendingAppPermission":Lcom/android/server/accounts/AccountManagerBackupHelper$PendingAppPermission;
    .end local v3    # "accountDigest":Ljava/lang/String;
    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "digest":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/accounts/AccountManagerBackupHelper;
    .restart local p1    # "data":[B
    .restart local p2    # "userId":I
    :cond_ce
    :goto_ce
    const/4 v13, 0x0

    goto/16 :goto_40

    .line 225
    :cond_d1
    nop

    .line 260
    .end local v14    # "permissionOuterDepth":I
    goto/16 :goto_26

    .line 263
    :cond_d4
    new-instance v0, Lcom/android/server/accounts/AccountManagerBackupHelper$CancelRestoreCommand;

    const/4 v1, 0x0

    invoke-direct {v0, v7, v1}, Lcom/android/server/accounts/AccountManagerBackupHelper$CancelRestoreCommand;-><init>(Lcom/android/server/accounts/AccountManagerBackupHelper;Lcom/android/server/accounts/AccountManagerBackupHelper$CancelRestoreCommand-IA;)V

    iput-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestoreCancelCommand:Ljava/lang/Runnable;

    .line 264
    iget-object v0, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mAccountManagerService:Lcom/android/server/accounts/AccountManagerService;

    iget-object v0, v0, Lcom/android/server/accounts/AccountManagerService;->mHandler:Lcom/android/server/accounts/AccountManagerService$MessageHandler;

    iget-object v1, v7, Lcom/android/server/accounts/AccountManagerBackupHelper;->mRestoreCancelCommand:Ljava/lang/Runnable;

    const-wide/32 v2, 0x36ee80

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_e8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_cd .. :try_end_e8} :catch_64
    .catch Ljava/io/IOException; {:try_start_cd .. :try_end_e8} :catch_64

    .line 268
    nop

    .end local v9    # "dataStream":Ljava/io/ByteArrayInputStream;
    .end local v10    # "parser":Lcom/android/modules/utils/TypedXmlPullParser;
    .end local v11    # "packageManager":Landroid/content/pm/PackageManager;
    .end local v12    # "permissionsOuterDepth":I
    goto :goto_f5

    .line 266
    :catch_ea
    move-exception v0

    move-object/from16 v8, p1

    :goto_ed
    nop

    .line 267
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "AccountManagerBackupHelper"

    const-string v2, "Error restoring app permissions"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 269
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_f5
    return-void
.end method
