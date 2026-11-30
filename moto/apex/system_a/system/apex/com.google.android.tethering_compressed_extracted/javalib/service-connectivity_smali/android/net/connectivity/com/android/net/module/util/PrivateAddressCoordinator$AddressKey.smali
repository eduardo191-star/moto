.class Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;
.super Ljava/lang/Object;
.source "PrivateAddressCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AddressKey"
.end annotation


# instance fields
.field private final mScope:I

.field private final mTetheringType:I


# direct methods
.method private constructor <init>(II)V
    .registers 3

    .line 442
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 443
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mTetheringType:I

    .line 444
    iput p2, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mScope:I

    return-void
.end method

.method synthetic constructor <init>(IILandroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;-><init>(II)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 454
    instance-of v0, p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 455
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;

    .line 457
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mTetheringType:I

    iget v2, p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mTetheringType:I

    if-ne v0, v2, :cond_16

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mScope:I

    iget p1, p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mScope:I

    if-ne p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 449
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mTetheringType:I

    shl-int/lit8 v0, v0, 0x10

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mScope:I

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 462
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AddressKey("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mTetheringType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$AddressKey;->mScope:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
