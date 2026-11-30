.class public Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;
.super Ljava/lang/Object;
.source "FiraOnControleeAddRemoveParams.java"


# instance fields
.field private final mAddress:Landroid/uwb/UwbAddress;

.field private final mReason:I


# direct methods
.method private constructor <init>(Landroid/uwb/UwbAddress;I)V
    .registers 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mAddress:Landroid/uwb/UwbAddress;

    .line 53
    iput p2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mReason:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/uwb/UwbAddress;ILcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$1;)V
    .registers 4

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;-><init>(Landroid/uwb/UwbAddress;I)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;
    .registers 4

    .line 73
    const-string v0, "mac_address_mode"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 74
    const-string v1, "address"

    .line 75
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    if-nez v0, :cond_10

    const/4 v0, 0x2

    goto :goto_12

    :cond_10
    const/16 v0, 0x8

    .line 74
    :goto_12
    invoke-static {v1, v2, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v0

    .line 80
    new-instance v1, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    invoke-direct {v1, v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;-><init>(Landroid/uwb/UwbAddress;)V

    const-string v0, "reason"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->setReason(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAddress()Landroid/uwb/UwbAddress;
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getReason()I
    .registers 1

    .line 89
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mReason:I

    return p0
.end method
