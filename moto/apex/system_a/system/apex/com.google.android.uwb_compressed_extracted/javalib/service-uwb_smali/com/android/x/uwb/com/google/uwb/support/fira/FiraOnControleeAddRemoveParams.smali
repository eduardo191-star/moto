.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;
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
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mAddress:Landroid/uwb/UwbAddress;

    .line 53
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mReason:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/uwb/UwbAddress;ILcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$1;)V
    .registers 4

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;-><init>(Landroid/uwb/UwbAddress;I)V

    return-void
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 58
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 59
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mAddress:Landroid/uwb/UwbAddress;

    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_f

    const/4 v2, 0x0

    .line 61
    :cond_f
    const-string v1, "mac_address_mode"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 62
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mAddress:Landroid/uwb/UwbAddress;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v1

    const-string v3, "address"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 63
    const-string v1, "reason"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->mReason:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
