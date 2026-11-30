.class public final Lcom/android/safetycenter/SafetySourceKey;
.super Ljava/lang/Object;
.source "SafetySourceKey.java"


# instance fields
.field private final mSourceId:Ljava/lang/String;

.field private final mUserId:I


# direct methods
.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/safetycenter/SafetySourceKey;->mSourceId:Ljava/lang/String;

    .line 39
    iput p2, p0, Lcom/android/safetycenter/SafetySourceKey;->mUserId:I

    return-void
.end method

.method public static of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;
    .registers 3

    .line 44
    new-instance v0, Lcom/android/safetycenter/SafetySourceKey;

    invoke-direct {v0, p0, p1}, Lcom/android/safetycenter/SafetySourceKey;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 61
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/SafetySourceKey;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 62
    :cond_a
    check-cast p1, Lcom/android/safetycenter/SafetySourceKey;

    .line 63
    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceKey;->mSourceId:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/safetycenter/SafetySourceKey;->mSourceId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget p0, p0, Lcom/android/safetycenter/SafetySourceKey;->mUserId:I

    iget p1, p1, Lcom/android/safetycenter/SafetySourceKey;->mUserId:I

    if-ne p0, p1, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public getSourceId()Ljava/lang/String;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/safetycenter/SafetySourceKey;->mSourceId:Ljava/lang/String;

    return-object p0
.end method

.method public getUserId()I
    .registers 1

    .line 55
    iget p0, p0, Lcom/android/safetycenter/SafetySourceKey;->mUserId:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/android/safetycenter/SafetySourceKey;->mSourceId:Ljava/lang/String;

    iget p0, p0, Lcom/android/safetycenter/SafetySourceKey;->mUserId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafetySourceKey{mSourceId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetySourceKey;->mSourceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mUserId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/safetycenter/SafetySourceKey;->mUserId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
