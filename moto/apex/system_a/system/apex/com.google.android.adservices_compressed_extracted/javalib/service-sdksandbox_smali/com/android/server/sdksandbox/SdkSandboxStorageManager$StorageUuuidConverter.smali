.class abstract Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;
.super Ljava/lang/Object;
.source "SdkSandboxStorageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StorageUuuidConverter"
.end annotation


# static fields
.field private static final UUID_DEFAULT:Ljava/util/UUID;

.field private static final UUID_PRIMARY_PHYSICAL_:Ljava/util/UUID;

.field private static final UUID_PRIVATE_INTERNAL:Ljava/lang/String;

.field private static final UUID_SYSTEM_:Ljava/util/UUID;


# direct methods
.method static bridge synthetic -$$Nest$smconvertToVolumeUuid(Ljava/util/UUID;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->convertToVolumeUuid(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 747
    const-string v0, "41217664-9172-527a-b3d5-edabb50a7d69"

    .line 748
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_DEFAULT:Ljava/util/UUID;

    .line 750
    const-string v0, "5d258386-e60d-59e3-826d-0089cdd42cc0"

    .line 751
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_SYSTEM_:Ljava/util/UUID;

    const/4 v0, 0x0

    .line 752
    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    .line 754
    const-string v0, "0f95a519-dae7-5abf-9519-fbd6209e05fd"

    .line 755
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_PRIMARY_PHYSICAL_:Ljava/util/UUID;

    return-void
.end method

.method private static convertToVolumeUuid(Ljava/util/UUID;)Ljava/lang/String;
    .registers 4

    .line 758
    sget-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_DEFAULT:Ljava/util/UUID;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 759
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_PRIVATE_INTERNAL:Ljava/lang/String;

    return-object p0

    .line 760
    :cond_b
    sget-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_PRIMARY_PHYSICAL_:Ljava/util/UUID;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 761
    const-string p0, "primary_physical"

    return-object p0

    .line 762
    :cond_16
    sget-object v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager$StorageUuuidConverter;->UUID_SYSTEM_:Ljava/util/UUID;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 763
    const-string p0, "system"

    return-object p0

    .line 765
    :cond_21
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 770
    const-string v1, "fafafafa-fafa-5afa-8afa-fafa"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_58

    const/16 p0, 0x1c

    .line 772
    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 773
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 776
    :cond_58
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
