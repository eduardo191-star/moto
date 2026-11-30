.class final Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;
.super Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
.source "AutoValue_Dexopter_GetDexoptNeededOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private flags:I

.field private needsToBePublic:Z

.field private profileMerged:Z

.field private set$0:B


# direct methods
.method constructor <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;
    .registers 5

    .line 102
    iget-byte v0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    const/4 v1, 0x7

    if-eq v0, v1, :cond_42

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    iget-byte v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_15

    .line 105
    const-string v1, " flags"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    :cond_15
    iget-byte v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_20

    .line 108
    const-string v1, " profileMerged"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    :cond_20
    iget-byte p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    and-int/lit8 p0, p0, 0x4

    if-nez p0, :cond_2b

    .line 111
    const-string p0, " needsToBePublic"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    :cond_2b
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing required properties:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 115
    :cond_42
    new-instance v0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;

    iget v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->flags:I

    iget-boolean v2, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->profileMerged:Z

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->needsToBePublic:Z

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;-><init>(IZZLcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions-IA;)V

    return-object v0
.end method

.method setFlags(I)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
    .registers 2

    .line 84
    iput p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->flags:I

    .line 85
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    return-object p0
.end method

.method setNeedsToBePublic(Z)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
    .registers 2

    .line 96
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->needsToBePublic:Z

    .line 97
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    return-object p0
.end method

.method setProfileMerged(Z)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
    .registers 2

    .line 90
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->profileMerged:Z

    .line 91
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;->set$0:B

    return-object p0
.end method
