.class public Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;
.super Ljava/lang/Object;
.source "ProtocolVersion.java"


# instance fields
.field private final mMajor:I

.field private final mMinor:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMajor:I

    .line 41
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMinor:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 69
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 70
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;

    .line 71
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMajor:I

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMajor:I

    if-ne v0, v2, :cond_15

    iget p1, p1, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMinor:I

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMinor:I

    if-ne p1, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v1
.end method

.method public getMajor()I
    .registers 1

    .line 55
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMajor:I

    return p0
.end method

.method public getMinor()I
    .registers 1

    .line 59
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMinor:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 64
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMajor:I

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMinor:I

    filled-new-array {v0, p0}, [I

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMajor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->mMinor:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
