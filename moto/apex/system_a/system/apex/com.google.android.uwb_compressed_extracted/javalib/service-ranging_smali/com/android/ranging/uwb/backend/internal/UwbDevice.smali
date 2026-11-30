.class public Lcom/android/ranging/uwb/backend/internal/UwbDevice;
.super Ljava/lang/Object;
.source "UwbDevice.java"


# instance fields
.field private final mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;


# direct methods
.method private constructor <init>(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-void
.end method

.method public static createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;
    .registers 2

    .line 30
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;-><init>(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 47
    :cond_4
    instance-of v0, p1, Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 50
    :cond_a
    check-cast p1, Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    .line 51
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    iget-object p1, p1, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 61
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->mAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "UwbDevice {%s}"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
