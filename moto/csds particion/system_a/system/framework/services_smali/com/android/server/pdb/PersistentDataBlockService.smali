.class public Lcom/android/server/pdb/PersistentDataBlockService;
.super Lcom/android/server/SystemService;
.source "PersistentDataBlockService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pdb/PersistentDataBlockService$InternalService;
    }
.end annotation


# static fields
.field public static final BOOTLOADER_LOCK_STATE:Ljava/lang/String; = "ro.boot.vbmeta.device_state"

.field public static final DIGEST_SIZE_BYTES:I = 0x20

.field private static final FLASH_LOCK_LOCKED:Ljava/lang/String; = "1"

.field private static final FLASH_LOCK_PROP:Ljava/lang/String; = "ro.boot.flash.locked"

.field private static final FLASH_LOCK_UNLOCKED:Ljava/lang/String; = "0"

.field static final FRP_CREDENTIAL_RESERVED_SIZE:I = 0x3e8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final FRP_SECRET_FILE:Ljava/lang/String; = "/data/system/frp_secret"

.field static final FRP_SECRET_MAGIC:[B
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final FRP_SECRET_SIZE:I = 0x20
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final FRP_SECRET_TMP_FILE:Ljava/lang/String; = "/data/system/frp_secret_tmp"

.field private static final GSI_RUNNING_PROP:Ljava/lang/String; = "ro.gsid.image_running"

.field private static final GSI_SANDBOX:Ljava/lang/String; = "/data/gsi_persistent_data"

.field static final HEADER_SIZE:I = 0x8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final INIT_WAIT_TIMEOUT:I = 0xa

.field static final MAX_DATA_BLOCK_SIZE:I = 0x19000
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MAX_FRP_CREDENTIAL_HANDLE_SIZE:I = 0x3e4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MAX_TEST_MODE_DATA_SIZE:I = 0x270c
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final OEM_UNLOCK_PROP:Ljava/lang/String; = "sys.oem_unlock_allowed"

.field private static final PARTITION_TYPE_MARKER:I = 0x19901873

.field private static final PAYJOY_ACCESS_BLOCK_SIZE:I

.field private static final PERSISTENT_DATA_BLOCK_PROP:Ljava/lang/String; = "ro.frp.pst"

.field private static final TAG:Ljava/lang/String;

.field static final TEST_MODE_RESERVED_SIZE:I = 0x2710
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final VERIFIED_BOOT_STATE:Ljava/lang/String; = "ro.boot.verifiedbootstate"


# instance fields
.field private mAllowedUid:I

.field private mBlockDeviceSize:J

.field private final mContext:Landroid/content/Context;

.field private final mDataBlockFile:Ljava/lang/String;

.field private mFrpActive:Z

.field private final mFrpEnforced:Z

.field private final mFrpSecretFile:Ljava/lang/String;

.field private final mFrpSecretTmpFile:Ljava/lang/String;

.field private final mInitDoneSignal:Ljava/util/concurrent/CountDownLatch;

.field private mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

.field private final mIsFileBacked:Z

.field private mIsWritable:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mService:Landroid/os/IBinder;


# direct methods
.method public static synthetic $r8$lambda$konnAXJEAnzKBClo_dB4T2g6MZ4(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->lambda$onStart$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAllowedUid(Lcom/android/server/pdb/PersistentDataBlockService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mAllowedUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBlockDeviceSize(Lcom/android/server/pdb/PersistentDataBlockService;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/pdb/PersistentDataBlockService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataBlockFile(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrpEnforced(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrpSecretFile(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretFile:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrpSecretTmpFile(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretTmpFile:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInitDoneSignal(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInitDoneSignal:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInternalService(Lcom/android/server/pdb/PersistentDataBlockService;)Lcom/android/server/pdb/PersistentDataBlockService$InternalService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsFileBacked(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsFileBacked:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsWritable(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsWritable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmFrpActive(Lcom/android/server/pdb/PersistentDataBlockService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsWritable(Lcom/android/server/pdb/PersistentDataBlockService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsWritable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomputeAndWriteDigestLocked(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->computeAndWriteDigestLocked()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcomputeDigestLocked(Lcom/android/server/pdb/PersistentDataBlockService;[B)[B
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->computeDigestLocked([B)[B

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdeactivateFrp(Lcom/android/server/pdb/PersistentDataBlockService;[B)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->deactivateFrp([B)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdoGetMaximumDataBlockSize(Lcom/android/server/pdb/PersistentDataBlockService;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->doGetMaximumDataBlockSize()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mdoGetOemUnlockEnabled(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->doGetOemUnlockEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdoSetOemUnlockEnabledLocked(Lcom/android/server/pdb/PersistentDataBlockService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->doSetOemUnlockEnabledLocked(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceChecksumValidity(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceChecksumValidity()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$menforceConfigureFrpPermission(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceConfigureFrpPermission()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceFactoryResetProtectionInactive(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceFactoryResetProtectionInactive()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceIsAdmin(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceIsAdmin()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceOemUnlockReadPermission(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceOemUnlockReadPermission()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceOemUnlockWritePermission(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceOemUnlockWritePermission()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforcePayJoyPermission(Lcom/android/server/pdb/PersistentDataBlockService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforcePayJoyPermission()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceUid(Lcom/android/server/pdb/PersistentDataBlockService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceUid(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menforceUserRestriction(Lcom/android/server/pdb/PersistentDataBlockService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceUserRestriction(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetBlockOutputChannel(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/nio/channels/FileChannel;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetBlockOutputChannelIgnoringFrp(Lcom/android/server/pdb/PersistentDataBlockService;)Ljava/nio/channels/FileChannel;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannelIgnoringFrp()Ljava/nio/channels/FileChannel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetPayJoyDataOffset(Lcom/android/server/pdb/PersistentDataBlockService;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getPayJoyDataOffset()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mgetTotalDataSizeLocked(Lcom/android/server/pdb/PersistentDataBlockService;Ljava/io/DataInputStream;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->getTotalDataSizeLocked(Ljava/io/DataInputStream;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhasFrpSecretMagic(Lcom/android/server/pdb/PersistentDataBlockService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->hasFrpSecretMagic()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnativeWipe(Lcom/android/server/pdb/PersistentDataBlockService;Ljava/lang/String;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->nativeWipe(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetOldSettingForBackworkCompatibility(Lcom/android/server/pdb/PersistentDataBlockService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->setOldSettingForBackworkCompatibility(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateFrpSecret(Lcom/android/server/pdb/PersistentDataBlockService;[B)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->updateFrpSecret([B)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetPAYJOY_ACCESS_BLOCK_SIZE()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 142
    const-class v0, Lcom/android/server/pdb/PersistentDataBlockService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    .line 163
    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_1a

    sput-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    .line 180
    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v0, v0

    rsub-int v0, v0, 0x3e0

    sput v0, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    return-void

    nop

    :array_1a
    .array-data 1
        -0x26t
        -0x3et
        -0x4t
        -0x33t
        -0x47t
        0x1bt
        0x9t
        -0x78t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 228
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 207
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    .line 208
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInitDoneSignal:Ljava/util/concurrent/CountDownLatch;

    .line 212
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mAllowedUid:I

    .line 213
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    .line 222
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 224
    iput-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsWritable:Z

    .line 943
    new-instance v2, Lcom/android/server/pdb/PersistentDataBlockService$1;

    invoke-direct {v2, p0}, Lcom/android/server/pdb/PersistentDataBlockService$1;-><init>(Lcom/android/server/pdb/PersistentDataBlockService;)V

    iput-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mService:Landroid/os/IBinder;

    .line 1515
    new-instance v2, Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/server/pdb/PersistentDataBlockService$InternalService;-><init>(Lcom/android/server/pdb/PersistentDataBlockService;Lcom/android/server/pdb/PersistentDataBlockService$InternalService-IA;)V

    iput-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    .line 229
    iput-object p1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    .line 230
    invoke-static {}, Landroid/security/Flags;->frpEnforcement()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    .line 231
    iget-boolean v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    iput-boolean v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 232
    const-string v2, "/data/system/frp_secret"

    iput-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretFile:Ljava/lang/String;

    .line 233
    const-string v2, "/data/system/frp_secret_tmp"

    iput-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretTmpFile:Ljava/lang/String;

    .line 234
    const-string/jumbo v2, "ro.gsid.image_running"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 235
    iput-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsFileBacked:Z

    .line 236
    const-string v0, "/data/gsi_persistent_data"

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    goto :goto_5c

    .line 238
    :cond_51
    iput-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsFileBacked:Z

    .line 239
    const-string/jumbo v0, "ro.frp.pst"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    .line 241
    :goto_5c
    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZLjava/lang/String;JZLjava/lang/String;Ljava/lang/String;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "isFileBacked"    # Z
    .param p3, "dataBlockFile"    # Ljava/lang/String;
    .param p4, "blockDeviceSize"    # J
    .param p6, "frpEnabled"    # Z
    .param p7, "frpSecretFile"    # Ljava/lang/String;
    .param p8, "frpSecretTmpFile"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 247
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 207
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    .line 208
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInitDoneSignal:Ljava/util/concurrent/CountDownLatch;

    .line 212
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mAllowedUid:I

    .line 213
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    .line 222
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 224
    iput-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsWritable:Z

    .line 943
    new-instance v0, Lcom/android/server/pdb/PersistentDataBlockService$1;

    invoke-direct {v0, p0}, Lcom/android/server/pdb/PersistentDataBlockService$1;-><init>(Lcom/android/server/pdb/PersistentDataBlockService;)V

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mService:Landroid/os/IBinder;

    .line 1515
    new-instance v0, Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService$InternalService;-><init>(Lcom/android/server/pdb/PersistentDataBlockService;Lcom/android/server/pdb/PersistentDataBlockService$InternalService-IA;)V

    iput-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    .line 248
    iput-object p1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    .line 249
    iput-boolean p2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsFileBacked:Z

    .line 250
    iput-object p3, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    .line 251
    iput-wide p4, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    .line 252
    iput-boolean p6, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    .line 253
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    iput-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 254
    iput-object p7, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretFile:Ljava/lang/String;

    .line 255
    iput-object p8, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretTmpFile:Ljava/lang/String;

    .line 256
    return-void
.end method

.method private computeAndWriteDigestLocked()Z
    .registers 6

    .line 535
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->computeDigestLocked([B)[B

    move-result-object v0

    .line 536
    .local v0, "digest":[B
    const/4 v1, 0x0

    if-eqz v0, :cond_3c

    .line 537
    :try_start_8
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_c} :catch_24

    .line 538
    .local v2, "channel":Ljava/nio/channels/FileChannel;
    const/16 v3, 0x20

    :try_start_e
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 539
    .local v3, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 540
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 541
    invoke-virtual {v2, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 542
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_1f
    .catchall {:try_start_e .. :try_end_1f} :catchall_26

    .line 543
    .end local v3    # "buf":Ljava/nio/ByteBuffer;
    :try_start_1f
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_24

    .line 546
    .end local v2    # "channel":Ljava/nio/channels/FileChannel;
    nop

    .line 547
    return v4

    .line 543
    :catch_24
    move-exception v2

    goto :goto_33

    .line 537
    .restart local v2    # "channel":Ljava/nio/channels/FileChannel;
    :catchall_26
    move-exception v3

    if-eqz v2, :cond_31

    :try_start_29
    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v4

    :try_start_2e
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_31
    nop

    .end local v0    # "digest":[B
    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    throw v3
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_33} :catch_24

    .line 543
    .end local v2    # "channel":Ljava/nio/channels/FileChannel;
    .restart local v0    # "digest":[B
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :goto_33
    nop

    .line 544
    .local v2, "e":Ljava/io/IOException;
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v4, "failed to write block checksum"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 545
    return v1

    .line 549
    .end local v2    # "e":Ljava/io/IOException;
    :cond_3c
    return v1
.end method

.method private computeDigestLocked([B)[B
    .registers 10
    .param p1, "storedDigest"    # [B

    .line 556
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_12
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_12} :catch_67

    .line 560
    .local v1, "inputStream":Ljava/io/DataInputStream;
    nop

    .line 564
    :try_start_13
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2
    :try_end_19
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_13 .. :try_end_19} :catch_5b

    .line 570
    .local v2, "md":Ljava/security/MessageDigest;
    nop

    .line 573
    const/16 v3, 0x20

    if-eqz p1, :cond_29

    :try_start_1e
    array-length v4, p1

    if-ne v4, v3, :cond_29

    .line 574
    invoke-virtual {v1, p1}, Ljava/io/DataInputStream;->read([B)I

    goto :goto_2c

    .line 589
    :catchall_25
    move-exception v0

    goto :goto_57

    .line 585
    :catch_27
    move-exception v3

    goto :goto_4a

    .line 576
    :cond_29
    invoke-virtual {v1, v3}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 580
    :goto_2c
    const/16 v4, 0x400

    new-array v4, v4, [B

    .line 581
    .local v4, "data":[B
    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v3}, Ljava/security/MessageDigest;->update([BII)V

    .line 582
    :goto_34
    invoke-virtual {v1, v4}, Ljava/io/DataInputStream;->read([B)I

    move-result v3

    move v6, v3

    .local v6, "read":I
    const/4 v7, -0x1

    if-eq v3, v7, :cond_40

    .line 583
    invoke-virtual {v2, v4, v5, v6}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_3f} :catch_27
    .catchall {:try_start_1e .. :try_end_3f} :catchall_25

    goto :goto_34

    .line 582
    :cond_40
    nop

    .line 589
    .end local v4    # "data":[B
    .end local v6    # "read":I
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 590
    nop

    .line 592
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    return-object v0

    .line 585
    :goto_4a
    nop

    .line 586
    .local v3, "e":Ljava/io/IOException;
    :try_start_4b
    sget-object v4, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v5, "failed to read partition"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_25

    .line 587
    nop

    .line 589
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 587
    return-object v0

    .line 589
    .end local v3    # "e":Ljava/io/IOException;
    :goto_57
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 590
    throw v0

    .line 565
    .end local v2    # "md":Ljava/security/MessageDigest;
    :catch_5b
    move-exception v2

    .line 567
    .local v2, "e":Ljava/security/NoSuchAlgorithmException;
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v4, "SHA-256 not supported?"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 568
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 569
    return-object v0

    .line 557
    .end local v1    # "inputStream":Ljava/io/DataInputStream;
    .end local v2    # "e":Ljava/security/NoSuchAlgorithmException;
    :catch_67
    move-exception v1

    .line 558
    .local v1, "e":Ljava/io/FileNotFoundException;
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "partition not available?"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 559
    return-object v0
.end method

.method private deactivateFrp([B)Z
    .registers 7
    .param p1, "secret"    # [B

    .line 802
    const/4 v0, 0x0

    if-eqz p1, :cond_8

    array-length v1, p1

    const/16 v2, 0x20

    if-eq v1, v2, :cond_9

    :cond_8
    goto :goto_69

    .line 807
    :cond_9
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 808
    :try_start_c
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->hasFrpSecretMagic()Z

    move-result v3

    if-nez v3, :cond_1f

    .line 809
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v4, "No FRP secret magic, system must have been upgraded."

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->writeFrpMagicAndDefaultSecret()V

    goto :goto_1f

    .line 812
    :catchall_1d
    move-exception v0

    goto :goto_67

    :cond_1f
    :goto_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_1d

    .line 814
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecret()[B

    move-result-object v1

    .line 815
    .local v1, "partitionSecret":[B
    if-eqz v1, :cond_29

    array-length v3, v1

    if-eq v3, v2, :cond_2a

    :cond_29
    goto :goto_5f

    .line 821
    :cond_2a
    invoke-static {p1, v1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v2

    if-eqz v2, :cond_40

    .line 822
    iput-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 823
    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "FRP secret matched, FRP deactivated."

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    invoke-direct {p0, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->setOldSettingForBackworkCompatibility(Z)V

    .line 825
    const/4 v0, 0x1

    return v0

    .line 827
    :cond_40
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FRP deactivation failed with secret "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 828
    invoke-static {}, Ljava/util/HexFormat;->of()Ljava/util/HexFormat;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/util/HexFormat;->formatHex([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 827
    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    return v0

    .line 816
    :goto_5f
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v3, "Failed to read FRP secret from persistent data partition"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    return v0

    .line 812
    .end local v1    # "partitionSecret":[B
    :goto_67
    :try_start_67
    monitor-exit v1
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_1d

    throw v0

    .line 803
    :goto_69
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "Attempted to deactivate FRP with a null or incorrectly-sized secret"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    return v0
.end method

.method private deactivateFrpWithFileSecret(Ljava/lang/String;)Z
    .registers 7
    .param p1, "frpSecretFile"    # Ljava/lang/String;

    .line 721
    const/4 v0, 0x0

    :try_start_1
    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->deactivateFrp([B)Z

    move-result v0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_f} :catch_10

    return v0

    .line 722
    :catch_10
    move-exception v1

    .line 723
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to read FRP secret file: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 723
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    return v0
.end method

.method private doGetMaximumDataBlockSize()J
    .registers 18

    .line 915
    sget-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    const-wide/16 v1, 0x1

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x2710

    const-wide/16 v7, 0x20

    const-wide/16 v9, 0x8

    const-wide/32 v11, 0x19000

    if-eqz v0, :cond_2b

    .line 916
    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x20

    int-to-long v13, v0

    .line 917
    .local v13, "frpSecretSize":J
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockDeviceSize()J

    move-result-wide v15

    sub-long/2addr v15, v9

    sub-long/2addr v15, v7

    sget v0, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    int-to-long v7, v0

    sub-long/2addr v15, v7

    sub-long/2addr v15, v5

    sub-long/2addr v15, v13

    sub-long/2addr v15, v3

    sub-long/2addr v15, v1

    .line 919
    .local v15, "actualSize":J
    cmp-long v0, v15, v11

    if-gtz v0, :cond_2a

    move-wide v11, v15

    :cond_2a
    return-wide v11

    .line 922
    .end local v13    # "frpSecretSize":J
    .end local v15    # "actualSize":J
    :cond_2b
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v13, :cond_38

    sget-object v13, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v13, v13

    add-int/lit8 v13, v13, 0x20

    int-to-long v13, v13

    goto :goto_3a

    :cond_38
    const-wide/16 v13, 0x0

    .line 923
    .restart local v13    # "frpSecretSize":J
    :goto_3a
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockDeviceSize()J

    move-result-wide v15

    sub-long/2addr v15, v9

    sub-long/2addr v15, v7

    sub-long/2addr v15, v5

    sub-long/2addr v15, v13

    sub-long/2addr v15, v3

    sub-long/2addr v15, v1

    .line 925
    .restart local v15    # "actualSize":J
    cmp-long v1, v15, v11

    if-gtz v1, :cond_49

    move-wide v11, v15

    :cond_49
    return-wide v11
.end method

.method private doGetOemUnlockEnabled()Z
    .registers 8

    .line 894
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_12
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_12} :catch_46

    .line 898
    .local v1, "inputStream":Ljava/io/DataInputStream;
    nop

    .line 901
    :try_start_13
    iget-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_33
    .catchall {:try_start_13 .. :try_end_16} :catchall_31

    .line 902
    :try_start_16
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockDeviceSize()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Ljava/io/DataInputStream;->skip(J)J

    .line 903
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    if-eqz v3, :cond_28

    const/4 v3, 0x1

    goto :goto_29

    :cond_28
    move v3, v0

    :goto_29
    monitor-exit v2
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_2e

    .line 909
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 903
    return v3

    .line 904
    :catchall_2e
    move-exception v3

    :try_start_2f
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    .end local v1    # "inputStream":Ljava/io/DataInputStream;
    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :try_start_30
    throw v3
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_31} :catch_33
    .catchall {:try_start_30 .. :try_end_31} :catchall_31

    .line 909
    .restart local v1    # "inputStream":Ljava/io/DataInputStream;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :catchall_31
    move-exception v0

    goto :goto_42

    .line 905
    :catch_33
    move-exception v2

    nop

    .line 906
    .local v2, "e":Ljava/io/IOException;
    :try_start_35
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "unable to access persistent partition"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_31

    .line 907
    nop

    .line 909
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 907
    return v0

    .line 909
    .end local v2    # "e":Ljava/io/IOException;
    :goto_42
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 910
    throw v0

    .line 895
    .end local v1    # "inputStream":Ljava/io/DataInputStream;
    :catch_46
    move-exception v1

    .line 896
    .local v1, "e":Ljava/io/FileNotFoundException;
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "partition not available"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    return v0
.end method

.method private doSetOemUnlockEnabledLocked(Z)V
    .registers 7
    .param p1, "enabled"    # Z

    .line 870
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_2e
    .catchall {:try_start_0 .. :try_end_4} :catchall_2c

    .line 871
    .local v0, "channel":Ljava/nio/channels/FileChannel;
    :try_start_4
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockDeviceSize()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 873
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 874
    .local v2, "data":Ljava/nio/ByteBuffer;
    if-eqz p1, :cond_17

    move v3, v1

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    :goto_18
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 875
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 876
    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 877
    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_30

    .line 878
    .end local v2    # "data":Ljava/nio/ByteBuffer;
    :try_start_24
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_2e
    .catchall {:try_start_24 .. :try_end_27} :catchall_2c

    .line 882
    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->setOemUnlockEnabledProperty(Z)V

    .line 883
    nop

    .line 884
    return-void

    .line 882
    :catchall_2c
    move-exception v0

    goto :goto_4a

    .line 878
    :catch_2e
    move-exception v0

    goto :goto_3d

    .line 870
    .restart local v0    # "channel":Ljava/nio/channels/FileChannel;
    :catchall_30
    move-exception v1

    if-eqz v0, :cond_3b

    :try_start_33
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception v2

    :try_start_38
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b
    :goto_3b
    nop

    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .end local p1    # "enabled":Z
    throw v1
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3d} :catch_2e
    .catchall {:try_start_38 .. :try_end_3d} :catchall_2c

    .line 878
    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .restart local p1    # "enabled":Z
    :goto_3d
    nop

    .line 879
    .local v0, "e":Ljava/io/IOException;
    :try_start_3e
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "unable to access persistent partition"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_46
    .catchall {:try_start_3e .. :try_end_46} :catchall_2c

    .line 882
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->setOemUnlockEnabledProperty(Z)V

    .line 880
    return-void

    .line 882
    .end local v0    # "e":Ljava/io/IOException;
    :goto_4a
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->setOemUnlockEnabledProperty(Z)V

    .line 883
    throw v0
.end method

.method private enforceChecksumValidity()Z
    .registers 6

    .line 511
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 513
    .local v0, "storedDigest":[B
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 514
    :try_start_7
    invoke-direct {p0, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->computeDigestLocked([B)[B

    move-result-object v2

    .line 515
    .local v2, "digest":[B
    if-eqz v2, :cond_13

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_14

    :cond_13
    goto :goto_19

    .line 520
    .end local v2    # "digest":[B
    :cond_14
    monitor-exit v1

    .line 522
    const/4 v1, 0x1

    return v1

    .line 520
    :catchall_17
    move-exception v2

    goto :goto_26

    .line 516
    .restart local v2    # "digest":[B
    :goto_19
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v4, "Formatting FRP partition..."

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lcom/android/server/pdb/PersistentDataBlockService;->formatPartitionLocked(Z)V

    .line 518
    monitor-exit v1

    return v3

    .line 520
    .end local v2    # "digest":[B
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_17

    throw v2
.end method

.method private enforceConfigureFrpPermission()V
    .registers 3

    .line 413
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.CONFIGURE_FACTORY_RESET_PROTECTION"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_10

    :cond_f
    goto :goto_18

    .line 416
    :cond_10
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Can\'t configure Factory Reset Protection. Requires CONFIGURE_FACTORY_RESET_PROTECTION"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 419
    :goto_18
    return-void
.end method

.method private enforceFactoryResetProtectionInactive()V
    .registers 3

    .line 1496
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->isFrpActive()Z

    move-result v0

    if-nez v0, :cond_b

    :cond_a
    goto :goto_1a

    .line 1497
    :cond_b
    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v1, "Attempt to update PDB was blocked because FRP is active."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1498
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "FRP is active"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1500
    :goto_1a
    return-void
.end method

.method private enforceIsAdmin()V
    .registers 5

    .line 428
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 429
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/UserManager;->isUserAdmin(I)Z

    move-result v1

    .line 430
    .local v1, "isAdmin":Z
    if-eqz v1, :cond_11

    .line 434
    return-void

    .line 431
    :cond_11
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Only the Admin user is allowed to change OEM unlock state"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private enforceOemUnlockReadPermission()V
    .registers 4

    .line 397
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_OEM_UNLOCK_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    nop

    if-ne v0, v1, :cond_1f

    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    .line 399
    const-string v2, "android.permission.OEM_UNLOCK_STATE"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v1, :cond_17

    goto :goto_1f

    .line 401
    :cond_17
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Can\'t access OEM unlock state. Requires READ_OEM_UNLOCK_STATE or OEM_UNLOCK_STATE permission."

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 404
    :cond_1f
    :goto_1f
    return-void
.end method

.method private enforceOemUnlockWritePermission()V
    .registers 4

    .line 407
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.OEM_UNLOCK_STATE"

    const-string v2, "Can\'t modify OEM unlock state"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    return-void
.end method

.method private enforcePayJoyPermission()V
    .registers 4

    .line 285
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "Can\'t access PayJoy Data Block in FRP"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    return-void
.end method

.method private enforceUid(I)V
    .registers 5
    .param p1, "callingUid"    # I

    .line 422
    iget v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mAllowedUid:I

    if-eq p1, v0, :cond_6

    if-nez p1, :cond_7

    :cond_6
    goto :goto_24

    .line 423
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " not allowed to access PDB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 425
    :goto_24
    return-void
.end method

.method private enforceUserRestriction(Ljava/lang/String;)V
    .registers 5
    .param p1, "userRestriction"    # Ljava/lang/String;

    .line 437
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 441
    return-void

    .line 438
    :cond_d
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OEM unlock is disallowed by user restriction: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private formatIfOemUnlockEnabled()V
    .registers 4

    .line 387
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->doGetOemUnlockEnabled()Z

    move-result v0

    .line 388
    .local v0, "enabled":Z
    if-eqz v0, :cond_12

    .line 389
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 390
    const/4 v2, 0x1

    :try_start_a
    invoke-virtual {p0, v2}, Lcom/android/server/pdb/PersistentDataBlockService;->formatPartitionLocked(Z)V

    .line 391
    monitor-exit v1

    goto :goto_12

    :catchall_f
    move-exception v2

    monitor-exit v1
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_f

    throw v2

    .line 393
    :cond_12
    :goto_12
    invoke-direct {p0, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->setOemUnlockEnabledProperty(Z)V

    .line 394
    return-void
.end method

.method private getAllowedUid()I
    .registers 9

    .line 259
    const-class v0, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerInternal;

    .line 260
    .local v0, "umInternal":Lcom/android/server/pm/UserManagerInternal;
    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerInternal;->getMainUserId()I

    move-result v1

    .line 261
    .local v1, "mainUserId":I
    if-gez v1, :cond_f

    .line 263
    const/4 v1, 0x0

    .line 265
    :cond_f
    iget-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 266
    const v3, 0x1040297

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 267
    .local v2, "allowedPackage":Ljava/lang/String;
    const/4 v3, -0x1

    .line 268
    .local v3, "allowedUid":I
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_49

    .line 270
    :try_start_23
    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/high16 v5, 0x100000

    invoke-virtual {v4, v2, v5, v1}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;II)I

    move-result v4
    :try_end_2f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_23 .. :try_end_2f} :catch_31

    move v3, v4

    .line 275
    goto :goto_49

    .line 272
    :catch_31
    move-exception v4

    .line 274
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    sget-object v5, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "not able to find package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 277
    .end local v4    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_49
    :goto_49
    return v3
.end method

.method private getBlockOutputChannel()Ljava/nio/channels/FileChannel;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 526
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceFactoryResetProtectionInactive()V

    .line 527
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannelIgnoringFrp()Ljava/nio/channels/FileChannel;

    move-result-object v0

    return-object v0
.end method

.method private getBlockOutputChannelIgnoringFrp()Ljava/nio/channels/FileChannel;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 531
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    const-string/jumbo v2, "rw"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    return-object v0
.end method

.method private getFrpSecret()[B
    .registers 4

    .line 798
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretDataOffset()J

    move-result-wide v0

    const/16 v2, 0x20

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/pdb/PersistentDataBlockService;->readDataBlock(JI)[B

    move-result-object v0

    return-object v0
.end method

.method private getPayJoyDataOffset()J
    .registers 5

    .line 281
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretMagicOffset()J

    move-result-wide v0

    sget v2, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private getTotalDataSizeLocked(Ljava/io/DataInputStream;)I
    .registers 4
    .param p1, "inputStream"    # Ljava/io/DataInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 445
    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/io/DataInputStream;->skipBytes(I)I

    .line 448
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v0

    .line 449
    .local v0, "blockId":I
    const v1, 0x19901873

    if-ne v0, v1, :cond_13

    .line 450
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .local v1, "totalDataSize":I
    goto :goto_14

    .line 452
    .end local v1    # "totalDataSize":I
    :cond_13
    const/4 v1, 0x0

    .line 454
    .restart local v1    # "totalDataSize":I
    :goto_14
    return v1
.end method

.method private hasFrpSecretMagic()Z
    .registers 4

    .line 787
    nop

    .line 788
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretMagicOffset()J

    move-result-wide v0

    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v2, v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/pdb/PersistentDataBlockService;->readDataBlock(JI)[B

    move-result-object v0

    .line 789
    .local v0, "frpMagic":[B
    if-nez v0, :cond_17

    .line 791
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "Failed to read FRP magic region."

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    const/4 v1, 0x0

    return v1

    .line 794
    :cond_17
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    return v1
.end method

.method private isPayJoyControlledDevice()Z
    .registers 6

    .line 291
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_12
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_12} :catch_43

    .line 295
    .local v1, "inputStream":Ljava/io/DataInputStream;
    nop

    .line 298
    :try_start_13
    iget-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_30
    .catchall {:try_start_13 .. :try_end_16} :catchall_2e

    .line 299
    :try_start_16
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getPayJoyDataOffset()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/io/DataInputStream;->skip(J)J

    .line 300
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readByte()B

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_25

    goto :goto_26

    :cond_25
    move v4, v0

    :goto_26
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_16 .. :try_end_27} :catchall_2b

    .line 306
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 300
    return v4

    .line 301
    :catchall_2b
    move-exception v3

    :try_start_2c
    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    .end local v1    # "inputStream":Ljava/io/DataInputStream;
    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :try_start_2d
    throw v3
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_2e} :catch_30
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2e

    .line 306
    .restart local v1    # "inputStream":Ljava/io/DataInputStream;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :catchall_2e
    move-exception v0

    goto :goto_3f

    .line 302
    :catch_30
    move-exception v2

    nop

    .line 303
    .local v2, "e":Ljava/io/IOException;
    :try_start_32
    const-string v3, "PayJoyAccessService"

    const-string/jumbo v4, "unable to access persistent partition"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_2e

    .line 304
    nop

    .line 306
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 304
    return v0

    .line 306
    .end local v2    # "e":Ljava/io/IOException;
    :goto_3f
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 307
    throw v0

    .line 292
    .end local v1    # "inputStream":Ljava/io/DataInputStream;
    :catch_43
    move-exception v1

    .line 293
    .local v1, "e":Ljava/io/FileNotFoundException;
    const-string v2, "PayJoyAccessService"

    const-string/jumbo v3, "partition not available"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return v0
.end method

.method private synthetic lambda$onStart$0()V
    .registers 3

    .line 314
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->enforceChecksumValidity()Z

    .line 315
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v0, :cond_17

    .line 316
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->automaticallyDeactivateFrpIfPossible()Z

    .line 317
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->doGetOemUnlockEnabled()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->setOemUnlockEnabledProperty(Z)V

    .line 318
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    invoke-direct {p0, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->setOldSettingForBackworkCompatibility(Z)V

    goto :goto_30

    .line 321
    :cond_17
    sget-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    if-eqz v0, :cond_2d

    .line 322
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->isPayJoyControlledDevice()Z

    move-result v0

    if-nez v0, :cond_30

    .line 323
    const-string v0, "PayJoyAccessService"

    const-string/jumbo v1, "not PJ controlled device"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->formatIfOemUnlockEnabled()V

    goto :goto_30

    .line 327
    :cond_2d
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->formatIfOemUnlockEnabled()V

    .line 331
    :cond_30
    :goto_30
    const-string/jumbo v0, "persistent_data_block"

    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mService:Landroid/os/IBinder;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 332
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->signalInitDone()V

    .line 333
    return-void
.end method

.method private moveFrpTempFileToPrimary()V
    .registers 6

    .line 731
    :try_start_0
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretTmpFile:Ljava/lang/String;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretFile:Ljava/lang/String;

    new-array v3, v1, [Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/nio/file/CopyOption;

    sget-object v4, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v4, v3, v1

    invoke-static {v0, v2, v3}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1b} :catch_1c

    .line 734
    goto :goto_24

    .line 732
    :catch_1c
    move-exception v0

    .line 733
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "Error moving FRP backup file to primary (ignored)"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 735
    .end local v0    # "e":Ljava/io/IOException;
    :goto_24
    return-void
.end method

.method private native nativeGetBlockDeviceSize(Ljava/lang/String;)J
.end method

.method private native nativeWipe(Ljava/lang/String;)I
.end method

.method private setOemUnlockEnabledProperty(Z)V
    .registers 4
    .param p1, "oemUnlockEnabled"    # Z

    .line 355
    if-eqz p1, :cond_5

    const-string v0, "1"

    goto :goto_7

    :cond_5
    const-string v0, "0"

    :goto_7
    const-string/jumbo v1, "sys.oem_unlock_allowed"

    invoke-virtual {p0, v1, v0}, Lcom/android/server/pdb/PersistentDataBlockService;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    return-void
.end method

.method private setOldSettingForBackworkCompatibility(Z)V
    .registers 7
    .param p1, "isActive"    # Z

    .line 345
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 347
    .local v0, "callingId":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "secure_frp_mode"

    .line 348
    if-eqz p1, :cond_11

    const/4 v4, 0x1

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    .line 347
    :goto_12
    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_1a

    .line 350
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 351
    nop

    .line 352
    return-void

    .line 350
    :catchall_1a
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 351
    throw v2
.end method

.method private updateFrpSecret([B)Z
    .registers 8
    .param p1, "secret"    # [B

    .line 756
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretTmpFile:Ljava/lang/String;

    new-array v2, v0, [Ljava/lang/String;

    .line 757
    invoke-static {v1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    sget-object v3, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    aput-object v3, v2, v0

    sget-object v3, Ljava/nio/file/StandardOpenOption;->CREATE:Ljava/nio/file/StandardOpenOption;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Ljava/nio/file/StandardOpenOption;->TRUNCATE_EXISTING:Ljava/nio/file/StandardOpenOption;

    const/4 v5, 0x2

    aput-object v3, v2, v5

    sget-object v3, Ljava/nio/file/StandardOpenOption;->SYNC:Ljava/nio/file/StandardOpenOption;

    const/4 v5, 0x3

    aput-object v3, v2, v5

    .line 756
    invoke-static {v1, p1, v2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_22} :catch_38

    .line 761
    nop

    .line 764
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretDataOffset()J

    move-result-wide v2

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {v1, v2, v3, v5}, Lcom/android/server/pdb/PersistentDataBlockService$InternalService;->-$$Nest$mwriteDataBuffer(Lcom/android/server/pdb/PersistentDataBlockService$InternalService;JLjava/nio/ByteBuffer;)Z

    move-result v1

    if-nez v1, :cond_34

    .line 765
    return v0

    .line 771
    :cond_34
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->moveFrpTempFileToPrimary()V

    .line 772
    return v4

    .line 758
    :catch_38
    move-exception v1

    .line 759
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v3, "Failed to write FRP secret file"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 760
    return v0
.end method

.method private waitForInitDoneSignal()V
    .registers 6

    .line 372
    const-string v0, "Service "

    :try_start_2
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInitDoneSignal:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xa

    invoke-virtual {v1, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 378
    nop

    .line 379
    return-void

    .line 373
    :cond_10
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " init timeout"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    throw v1
    :try_end_2c
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2c} :catch_2c

    .line 375
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :catch_2c
    move-exception v1

    .line 376
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 377
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " init interrupted"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private writeFrpMagicAndDefaultSecret()V
    .registers 6

    .line 834
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannelIgnoringFrp()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_44

    .line 835
    .local v0, "channel":Ljava/nio/channels/FileChannel;
    :try_start_4
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_49

    .line 836
    :try_start_7
    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v3, "Writing default FRP secret"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretDataOffset()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 838
    const/16 v2, 0x20

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 839
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 841
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v4, "Writing FRP secret magic"

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretMagicOffset()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 843
    sget-object v3, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 844
    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 846
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 847
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_7 .. :try_end_40} :catchall_46

    .line 848
    :try_start_40
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_43} :catch_44

    .line 850
    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    goto :goto_5e

    .line 848
    :catch_44
    move-exception v0

    goto :goto_56

    .line 847
    .restart local v0    # "channel":Ljava/nio/channels/FileChannel;
    :catchall_46
    move-exception v2

    :try_start_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :try_start_48
    throw v2
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_49

    .line 834
    .restart local v0    # "channel":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :catchall_49
    move-exception v1

    if-eqz v0, :cond_54

    :try_start_4c
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_54

    :catchall_50
    move-exception v2

    :try_start_51
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_54
    :goto_54
    nop

    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    throw v1
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_56} :catch_44

    .line 848
    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    :goto_56
    nop

    .line 849
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "Failed to write FRP magic and default secret"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 851
    .end local v0    # "e":Ljava/io/IOException;
    :goto_5e
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->computeAndWriteDigestLocked()Z

    .line 852
    return-void
.end method


# virtual methods
.method activateFrp()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 780
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 781
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 782
    iget-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->setOldSettingForBackworkCompatibility(Z)V

    .line 783
    monitor-exit v0

    .line 784
    return-void

    .line 783
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_d

    throw v1
.end method

.method automaticallyDeactivateFrpIfPossible()Z
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 680
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 681
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretFile:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->deactivateFrpWithFileSecret(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    .line 682
    monitor-exit v0

    return v2

    .line 716
    :catchall_e
    move-exception v1

    goto :goto_5a

    .line 685
    :cond_10
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v3, "Failed to deactivate with primary secret file, trying backup."

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpSecretTmpFile:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->deactivateFrpWithFileSecret(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 688
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->moveFrpTempFileToPrimary()V

    .line 689
    monitor-exit v0

    return v2

    .line 692
    :cond_24
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v3, "Failed to deactivate with backup secret file, trying default secret."

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    const/16 v1, 0x20

    new-array v1, v1, [B

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->deactivateFrp([B)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 694
    monitor-exit v0

    return v2

    .line 706
    :cond_37
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->isUpgradingFromPreVRelease()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_51

    .line 707
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v4, "Upgrading from Android 14 or lower, defaulting FRP secret"

    invoke-static {v1, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->writeFrpMagicAndDefaultSecret()V

    .line 709
    iput-boolean v3, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    .line 710
    iget-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->setOldSettingForBackworkCompatibility(Z)V

    .line 711
    monitor-exit v0

    return v2

    .line 714
    :cond_51
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "Did not find valid FRP secret, FRP remains active."

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    monitor-exit v0

    return v3

    .line 716
    :goto_5a
    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_3 .. :try_end_5b} :catchall_e

    throw v1
.end method

.method formatPartitionLocked(Z)V
    .registers 15
    .param p1, "setOemUnlockEnabled"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 598
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockOutputChannelIgnoringFrp()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_eb

    .line 602
    .local v0, "channel":Ljava/nio/channels/FileChannel;
    const/16 v1, 0x28

    .line 603
    .local v1, "header_size":I
    :try_start_6
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 604
    .local v2, "buf":Ljava/nio/ByteBuffer;
    const/16 v3, 0x20

    new-array v4, v3, [B

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 605
    const v4, 0x19901873

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 606
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 607
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 608
    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 609
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 613
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockDeviceSize()J

    move-result-wide v6

    long-to-int v6, v6

    sub-int/2addr v6, v1

    .line 614
    .local v6, "payload_size":I
    sget-boolean v7, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    const/16 v8, 0x3e8

    if-eqz v7, :cond_47

    .line 615
    sget v7, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    sub-int v7, v6, v7

    add-int/lit16 v7, v7, -0x2710

    sget-object v9, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v9, v9

    sub-int/2addr v7, v9

    sub-int/2addr v7, v3

    sub-int/2addr v7, v8

    sub-int/2addr v7, v5

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    move-object v2, v7

    goto :goto_6b

    .line 598
    .end local v1    # "header_size":I
    .end local v2    # "buf":Ljava/nio/ByteBuffer;
    .end local v6    # "payload_size":I
    :catchall_44
    move-exception v1

    goto/16 :goto_ed

    .line 618
    .restart local v1    # "header_size":I
    .restart local v2    # "buf":Ljava/nio/ByteBuffer;
    .restart local v6    # "payload_size":I
    :cond_47
    iget-boolean v7, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v7, :cond_5e

    .line 619
    sget v7, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    sub-int v7, v6, v7

    add-int/lit16 v7, v7, -0x2710

    sget-object v9, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v9, v9

    sub-int/2addr v7, v9

    sub-int/2addr v7, v3

    sub-int/2addr v7, v8

    sub-int/2addr v7, v5

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    move-object v2, v7

    goto :goto_6b

    .line 623
    :cond_5e
    sget v7, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    sub-int v7, v6, v7

    add-int/lit16 v7, v7, -0x2710

    sub-int/2addr v7, v8

    sub-int/2addr v7, v5

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    move-object v2, v7

    .line 627
    :goto_6b
    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 628
    invoke-virtual {v0, v5}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 629
    sget-boolean v7, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    if-eqz v7, :cond_80

    .line 630
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v9

    sget v7, Lcom/android/server/pdb/PersistentDataBlockService;->PAYJOY_ACCESS_BLOCK_SIZE:I

    int-to-long v11, v7

    add-long/2addr v9, v11

    invoke-virtual {v0, v9, v10}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 633
    :cond_80
    iget-boolean v7, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v7, :cond_a8

    .line 634
    sget-object v7, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v9, "Writing FRP secret magic"

    invoke-static {v7, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    sget-object v7, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 637
    sget-object v7, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v9, "Writing default FRP secret"

    invoke-static {v7, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 639
    invoke-virtual {v0, v5}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 641
    iput-boolean v4, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    goto :goto_ba

    .line 643
    :cond_a8
    sget-boolean v7, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    if-eqz v7, :cond_ba

    .line 644
    sget-object v7, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v7, v7

    add-int/2addr v7, v3

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 645
    invoke-virtual {v0, v5}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 651
    :cond_ba
    :goto_ba
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v9

    const-wide/16 v11, 0x2710

    add-long/2addr v9, v11

    invoke-virtual {v0, v9, v10}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 655
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    move-object v2, v3

    .line 656
    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 657
    invoke-virtual {v0, v5}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 660
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    move-object v2, v3

    .line 661
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 662
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 663
    invoke-virtual {v0, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 664
    invoke-virtual {v0, v5}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_e0
    .catchall {:try_start_6 .. :try_end_e0} :catchall_44

    .line 665
    .end local v1    # "header_size":I
    .end local v2    # "buf":Ljava/nio/ByteBuffer;
    .end local v6    # "payload_size":I
    :try_start_e0
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_e3
    .catch Ljava/io/IOException; {:try_start_e0 .. :try_end_e3} :catch_eb

    .line 668
    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    nop

    .line 670
    invoke-direct {p0, p1}, Lcom/android/server/pdb/PersistentDataBlockService;->doSetOemUnlockEnabledLocked(Z)V

    .line 671
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->computeAndWriteDigestLocked()Z

    .line 672
    return-void

    .line 665
    :catch_eb
    move-exception v0

    goto :goto_f9

    .line 598
    .restart local v0    # "channel":Ljava/nio/channels/FileChannel;
    :goto_ed
    if-eqz v0, :cond_f7

    :try_start_ef
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_f2
    .catchall {:try_start_ef .. :try_end_f2} :catchall_f3

    goto :goto_f7

    :catchall_f3
    move-exception v2

    :try_start_f4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f7
    :goto_f7
    nop

    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .end local p1    # "setOemUnlockEnabled":Z
    throw v1
    :try_end_f9
    .catch Ljava/io/IOException; {:try_start_f4 .. :try_end_f9} :catch_eb

    .line 665
    .end local v0    # "channel":Ljava/nio/channels/FileChannel;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .restart local p1    # "setOemUnlockEnabled":Z
    :goto_f9
    nop

    .line 666
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "failed to format block"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 667
    return-void
.end method

.method getBlockDeviceSize()J
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 459
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 460
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-nez v1, :cond_1f

    .line 461
    iget-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mIsFileBacked:Z

    if-eqz v1, :cond_17

    .line 462
    const-wide/32 v1, 0x19000

    iput-wide v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    goto :goto_1f

    .line 467
    :catchall_15
    move-exception v1

    goto :goto_23

    .line 464
    :cond_17
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/pdb/PersistentDataBlockService;->nativeGetBlockDeviceSize(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    .line 467
    :cond_1f
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_15

    .line 469
    iget-wide v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mBlockDeviceSize:J

    return-wide v0

    .line 467
    :goto_23
    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_15

    throw v1
.end method

.method getFrpCredentialDataOffset()J
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 487
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getOemUnlockDataOffset()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method getFrpSecretDataOffset()J
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 497
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getTestHarnessModeDataOffset()J

    move-result-wide v0

    const-wide/16 v2, 0x20

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method getFrpSecretMagicOffset()J
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 492
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpSecretDataOffset()J

    move-result-wide v0

    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v2, v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method getInterfaceForTesting()Landroid/service/persistentdata/IPersistentDataBlockService;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 935
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mService:Landroid/os/IBinder;

    invoke-static {v0}, Landroid/service/persistentdata/IPersistentDataBlockService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/persistentdata/IPersistentDataBlockService;

    move-result-object v0

    return-object v0
.end method

.method getInternalInterfaceForTesting()Lcom/android/server/pdb/PersistentDataBlockManagerInternal;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 940
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    return-object v0
.end method

.method getMaximumFrpDataSize()I
    .registers 10
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 475
    sget-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    const-wide/16 v1, 0x8

    const-wide/16 v3, 0x20

    if-eqz v0, :cond_10

    .line 476
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getPayJoyDataOffset()J

    move-result-wide v5

    sub-long/2addr v5, v3

    sub-long/2addr v5, v1

    long-to-int v0, v5

    return v0

    .line 478
    :cond_10
    iget-boolean v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpEnforced:Z

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/android/server/pdb/PersistentDataBlockService;->FRP_SECRET_MAGIC:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x20

    int-to-long v5, v0

    goto :goto_1d

    :cond_1b
    const-wide/16 v5, 0x0

    .line 479
    .local v5, "frpSecretSize":J
    :goto_1d
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getTestHarnessModeDataOffset()J

    move-result-wide v7

    sub-long/2addr v7, v3

    sub-long/2addr v7, v1

    sub-long/2addr v7, v5

    long-to-int v0, v7

    return v0
.end method

.method getOemUnlockDataOffset()J
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 507
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getBlockDeviceSize()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method getTestHarnessModeDataOffset()J
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 502
    invoke-virtual {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getFrpCredentialDataOffset()J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method isFrpActive()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 739
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 743
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mFrpActive:Z

    monitor-exit v0

    return v1

    .line 744
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method isUpgradingFromPreVRelease()Z
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1504
    nop

    .line 1505
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    .line 1506
    .local v0, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    if-nez v0, :cond_14

    .line 1507
    sget-object v1, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to retrieve PackageManagerInternal"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1508
    const/4 v1, 0x0

    return v1

    .line 1511
    :cond_14
    nop

    .line 1512
    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManagerInternal;->isUpgradingFromLowerThan(I)Z

    move-result v1

    .line 1511
    return v1
.end method

.method public onBootPhase(I)V
    .registers 4
    .param p1, "phase"    # I

    .line 361
    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_14

    .line 362
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->waitForInitDoneSignal()V

    .line 364
    invoke-direct {p0}, Lcom/android/server/pdb/PersistentDataBlockService;->getAllowedUid()I

    move-result v0

    iput v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mAllowedUid:I

    .line 365
    const-class v0, Lcom/android/server/pdb/PersistentDataBlockManagerInternal;

    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInternalService:Lcom/android/server/pdb/PersistentDataBlockService$InternalService;

    invoke-static {v0, v1}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 367
    :cond_14
    invoke-super {p0, p1}, Lcom/android/server/SystemService;->onBootPhase(I)V

    .line 368
    return-void
.end method

.method public onStart()V
    .registers 4

    .line 313
    new-instance v0, Lcom/android/server/pdb/PersistentDataBlockService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/pdb/PersistentDataBlockService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pdb/PersistentDataBlockService;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/android/server/pdb/PersistentDataBlockService;->TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".onStart"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    .line 334
    return-void
.end method

.method readDataBlock(JI)[B
    .registers 8
    .param p1, "offset"    # J
    .param p3, "length"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 856
    :try_start_0
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mDataBlockFile:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_21

    .line 858
    .local v0, "inputStream":Ljava/io/DataInputStream;
    :try_start_11
    iget-object v1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_26

    .line 859
    :try_start_14
    invoke-virtual {v0, p1, p2}, Ljava/io/DataInputStream;->skip(J)J

    .line 860
    new-array v2, p3, [B

    .line 861
    .local v2, "bytes":[B
    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    .line 862
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_23

    .line 864
    :try_start_1d
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_20} :catch_21

    .line 862
    return-object v2

    .line 864
    .end local v0    # "inputStream":Ljava/io/DataInputStream;
    .end local v2    # "bytes":[B
    :catch_21
    move-exception v0

    goto :goto_30

    .line 863
    .restart local v0    # "inputStream":Ljava/io/DataInputStream;
    :catchall_23
    move-exception v2

    :try_start_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    .end local v0    # "inputStream":Ljava/io/DataInputStream;
    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .end local p1    # "offset":J
    .end local p3    # "length":I
    :try_start_25
    throw v2
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_26

    .line 856
    .restart local v0    # "inputStream":Ljava/io/DataInputStream;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .restart local p1    # "offset":J
    .restart local p3    # "length":I
    :catchall_26
    move-exception v1

    :try_start_27
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_2f

    :catchall_2b
    move-exception v2

    :try_start_2c
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .end local p1    # "offset":J
    .end local p3    # "length":I
    :goto_2f
    throw v1
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_30} :catch_21

    .line 864
    .end local v0    # "inputStream":Ljava/io/DataInputStream;
    .restart local p0    # "this":Lcom/android/server/pdb/PersistentDataBlockService;
    .restart local p1    # "offset":J
    .restart local p3    # "length":I
    :goto_30
    nop

    .line 865
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string/jumbo v2, "persistent partition not readable"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method setAllowedUid(I)V
    .registers 2
    .param p1, "uid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 383
    iput p1, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mAllowedUid:I

    .line 384
    return-void
.end method

.method setProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 888
    invoke-static {p1, p2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 889
    return-void
.end method

.method signalInitDone()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 338
    iget-object v0, p0, Lcom/android/server/pdb/PersistentDataBlockService;->mInitDoneSignal:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 339
    return-void
.end method
