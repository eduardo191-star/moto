.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;
.super Ljava/lang/Object;
.source "RfTestNotification.java"


# instance fields
.field private final mRfTestNtfData:[B

.field private final mRfTestOperationType:I


# direct methods
.method private constructor <init>(I[B)V
    .registers 3

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->mRfTestOperationType:I

    .line 68
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->mRfTestNtfData:[B

    return-void
.end method

.method synthetic constructor <init>(I[BLcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$1;)V
    .registers 4

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;-><init>(I[B)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 76
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 78
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static getBundleVersion()I
    .registers 1

    .line 0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 96
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 97
    const-string v1, "bundle_version"

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->getBundleVersion()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 98
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->mRfTestNtfData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "rf_test_ntf_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 99
    const-string v1, "rf_operation_type"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->mRfTestOperationType:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
