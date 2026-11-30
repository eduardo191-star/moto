.class public final Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;
.super Ljava/lang/Object;
.source "SafetyCenterConfigReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterConfigReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExternalSafetySource"
.end annotation


# instance fields
.field private final mHasEntryInStatelessGroup:Z

.field private final mSafetySource:Landroid/safetycenter/config/SafetySource;


# direct methods
.method private constructor <init>(Landroid/safetycenter/config/SafetySource;Z)V
    .registers 3

    .line 456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 457
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    .line 458
    iput-boolean p2, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mHasEntryInStatelessGroup:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/safetycenter/config/SafetySource;ZLcom/android/safetycenter/SafetyCenterConfigReader-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;-><init>(Landroid/safetycenter/config/SafetySource;Z)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 477
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 478
    :cond_a
    check-cast p1, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;

    .line 479
    iget-boolean v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mHasEntryInStatelessGroup:Z

    iget-boolean v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mHasEntryInStatelessGroup:Z

    if-ne v1, v3, :cond_1d

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    iget-object p1, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    .line 480
    invoke-virtual {p0, p1}, Landroid/safetycenter/config/SafetySource;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public getSafetySource()Landroid/safetycenter/config/SafetySource;
    .registers 1

    .line 463
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    return-object p0
.end method

.method public hasEntryInStatelessGroup()Z
    .registers 1

    .line 471
    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mHasEntryInStatelessGroup:Z

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 485
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mHasEntryInStatelessGroup:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 490
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ExternalSafetySource{mSafetySource="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mSafetySource:Landroid/safetycenter/config/SafetySource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mHasEntryInStatelessGroup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$ExternalSafetySource;->mHasEntryInStatelessGroup:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
