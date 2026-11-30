.class public Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;
.super Ljava/lang/Object;
.source "FiraControleeParams.java"


# instance fields
.field private mAction:I

.field private mAddressList:[Landroid/uwb/UwbAddress;

.field private mSubSessionIdList:[I

.field private mSubSessionKeyList:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 172
    iput v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAction:I

    const/4 v0, 0x0

    .line 173
    iput-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    .line 174
    iput-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionIdList:[I

    .line 175
    iput-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionKeyList:[B

    return-void
.end method

.method private checkAddressList()V
    .registers 8

    .line 199
    iget-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 200
    iget-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v0, v0

    if-lez v0, :cond_13

    move v0, v2

    goto :goto_14

    :cond_13
    move v0, v1

    :goto_14
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 201
    iget-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v3, v0

    move v4, v1

    :goto_1b
    const/4 v5, 0x2

    if-ge v4, v3, :cond_32

    aget-object v6, v0, v4

    .line 202
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    invoke-virtual {v6}, Landroid/uwb/UwbAddress;->size()I

    move-result v6

    if-ne v6, v5, :cond_2b

    move v5, v2

    goto :goto_2c

    :cond_2b
    move v5, v1

    :goto_2c
    invoke-static {v5}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 206
    :cond_32
    iget-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionIdList:[I

    if-eqz v0, :cond_3f

    array-length v0, v0

    iget-object v3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v3, v3

    if-ne v0, v3, :cond_3d

    goto :goto_3f

    :cond_3d
    move v0, v1

    goto :goto_40

    :cond_3f
    :goto_3f
    move v0, v2

    :goto_40
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 212
    iget-object v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionKeyList:[B

    if-eqz v0, :cond_67

    .line 213
    iget v3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAction:I

    if-ne v3, v5, :cond_58

    .line 214
    array-length v0, v0

    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionIdList:[I

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x10

    if-ne v0, p0, :cond_54

    move v1, v2

    :cond_54
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    :cond_58
    const/4 v4, 0x3

    if-ne v3, v4, :cond_67

    .line 217
    array-length v0, v0

    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionIdList:[I

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x20

    if-ne v0, p0, :cond_64

    move v1, v2

    :cond_64
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(Z)V

    :cond_67
    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;
    .registers 7

    .line 224
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->checkAddressList()V

    .line 225
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;

    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAction:I

    iget-object v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    iget-object v3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionIdList:[I

    iget-object v4, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionKeyList:[B

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;-><init>(I[Landroid/uwb/UwbAddress;[I[BLcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$1;)V

    return-object v0
.end method

.method public setAction(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;
    .registers 2

    .line 178
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAction:I

    return-object p0
.end method

.method public setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;
    .registers 2

    .line 183
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public setSubSessionIdList([I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;
    .registers 2

    .line 188
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionIdList:[I

    return-object p0
.end method

.method public setSubSessionKeyList([B)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;
    .registers 2

    .line 194
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams$Builder;->mSubSessionKeyList:[B

    return-object p0
.end method
