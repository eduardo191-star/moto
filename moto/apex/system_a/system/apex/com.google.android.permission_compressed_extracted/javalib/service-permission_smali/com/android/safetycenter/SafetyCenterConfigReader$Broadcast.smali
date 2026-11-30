.class final Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;
.super Ljava/lang/Object;
.source "SafetyCenterConfigReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterConfigReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Broadcast"
.end annotation


# instance fields
.field private final mPackageName:Ljava/lang/String;

.field private final mSourceIdsForManagedProfiles:Ljava/util/List;

.field private final mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

.field private final mSourceIdsForPrivateProfile:Ljava/util/List;

.field private final mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

.field private final mSourceIdsForProfileParent:Ljava/util/List;

.field private final mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSourceIdsForManagedProfiles(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSourceIdsForManagedProfilesOnPageOpen(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSourceIdsForPrivateProfile(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSourceIdsForPrivateProfileOnPageOpen(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSourceIdsForProfileParent(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSourceIdsForProfileParentOnPageOpen(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    return-object p0
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 511
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 504
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    .line 505
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    .line 506
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    .line 507
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    .line 508
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    .line 509
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    .line 512
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mPackageName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/android/safetycenter/SafetyCenterConfigReader-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 562
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 563
    :cond_a
    check-cast p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;

    .line 564
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mPackageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    .line 565
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    .line 566
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    .line 568
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    .line 569
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    iget-object v3, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    .line 571
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    iget-object p1, p1, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    .line 572
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_53

    return v0

    :cond_53
    return v2
.end method

.method getPackageName()Ljava/lang/String;
    .registers 1

    .line 517
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method getSourceIdsForProfileType(I)Ljava/util/List;
    .registers 3

    if-eqz p1, :cond_2c

    const/4 v0, 0x1

    if-eq p1, v0, :cond_25

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1e

    .line 534
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "source ids asked for unexpected profile "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterConfigReade"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 532
    :cond_1e
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 530
    :cond_25
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 528
    :cond_2c
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method getSourceIdsOnPageOpenForProfileType(I)Ljava/util/List;
    .registers 3

    if-eqz p1, :cond_2c

    const/4 v0, 0x1

    if-eq p1, v0, :cond_25

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1e

    .line 554
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "source ids asked for unexpected profile "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterConfigReade"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 552
    :cond_1e
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 550
    :cond_25
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 548
    :cond_2c
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 8

    .line 578
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mPackageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    iget-object v6, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 590
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Broadcast{mPackageName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mSourceIdsForProfileParent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParent:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceIdsForProfileParentOnPageOpen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForProfileParentOnPageOpen:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceIdsForManagedProfiles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfiles:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceIdsForManagedProfilesOnPageOpen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForManagedProfilesOnPageOpen:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceIdsForPrivateProfile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfile:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSourceIdsForPrivateProfileOnPageOpen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->mSourceIdsForPrivateProfileOnPageOpen:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
