.class public Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;
.super Ljava/lang/Object;
.source "FiraOnControleeAddRemoveParams.java"


# instance fields
.field private final mAddress:Landroid/uwb/UwbAddress;

.field private mReason:I


# direct methods
.method public constructor <init>(Landroid/uwb/UwbAddress;)V
    .registers 3

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 95
    iput v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->mReason:I

    .line 101
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->mAddress:Landroid/uwb/UwbAddress;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;
    .registers 4

    .line 117
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->mAddress:Landroid/uwb/UwbAddress;

    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->mReason:I

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;-><init>(Landroid/uwb/UwbAddress;ILcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$1;)V

    return-object v0
.end method

.method public setReason(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;
    .registers 2

    .line 108
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->mReason:I

    return-object p0
.end method
