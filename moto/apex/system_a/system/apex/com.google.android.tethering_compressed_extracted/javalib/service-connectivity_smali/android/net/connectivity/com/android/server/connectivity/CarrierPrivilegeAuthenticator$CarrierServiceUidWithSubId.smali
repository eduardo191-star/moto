.class Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;
.super Ljava/lang/Object;
.source "CarrierPrivilegeAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CarrierServiceUidWithSubId"
.end annotation


# instance fields
.field final mSubId:I

.field final mUid:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    .line 175
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 180
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 183
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;

    .line 184
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    if-ne v0, v2, :cond_16

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    if-ne p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 189
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mUid:I

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$CarrierServiceUidWithSubId;->mSubId:I

    add-int/2addr v0, p0

    return v0
.end method
