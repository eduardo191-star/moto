.class public abstract Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;
.super Lcom/android/x/ranging/com/google/uwb/support/base/Params;
.source "FiraParams.java"


# static fields
.field public static final PROTOCOL_VERSION_1_1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

.field public static final PROTOCOL_VERSION_2_0:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

.field private static final sExtendedForbiddenUwbAddress:[B

.field private static final sShortForbiddenUwbAddress:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 48
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 49
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, v2, v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_2_0:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 1253
    new-array v0, v2, [B

    fill-array-data v0, :array_22

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->sShortForbiddenUwbAddress:[B

    const/16 v0, 0x8

    .line 1254
    new-array v0, v0, [B

    fill-array-data v0, :array_28

    sput-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->sExtendedForbiddenUwbAddress:[B

    return-void

    :array_22
    .array-data 1
        -0x1t
        -0x1t
    .end array-data

    nop

    :array_28
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;-><init>()V

    return-void
.end method

.method public static getExtendedForbiddenAddress()[B
    .registers 1

    .line 1270
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->sExtendedForbiddenUwbAddress:[B

    return-object v0
.end method

.method public static getShortForbiddenAddress()[B
    .registers 1

    .line 1266
    sget-object v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->sShortForbiddenUwbAddress:[B

    return-object v0
.end method

.method public static isCorrectProtocol(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 45
    const-string v0, "fira"

    invoke-static {p0, v0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->isProtocol(Landroid/os/PersistableBundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static longToUwbAddress(JI)Landroid/uwb/UwbAddress;
    .registers 4

    const/16 v0, 0x8

    .line 1275
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1276
    invoke-virtual {v0, p0, p1}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 1277
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p0, p2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method public static uwbAddressToLong(Landroid/uwb/UwbAddress;)J
    .registers 3

    .line 1282
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    const/16 v0, 0x8

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 1283
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public final getProtocolName()Ljava/lang/String;
    .registers 1

    .line 41
    const-string p0, "fira"

    return-object p0
.end method
