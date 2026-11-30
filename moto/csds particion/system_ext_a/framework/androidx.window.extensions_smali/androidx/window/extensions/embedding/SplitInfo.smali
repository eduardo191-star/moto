.class public Landroidx/window/extensions/embedding/SplitInfo;
.super Ljava/lang/Object;
.source "SplitInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitInfo$Token;
    }
.end annotation


# instance fields
.field private final mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

.field private final mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

.field private final mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private final mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/ActivityStack;Landroidx/window/extensions/embedding/ActivityStack;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitInfo$Token;)V
    .registers 5
    .param p1, "primaryActivityStack"    # Landroidx/window/extensions/embedding/ActivityStack;
    .param p2, "secondaryActivityStack"    # Landroidx/window/extensions/embedding/ActivityStack;
    .param p3, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p4, "token"    # Landroidx/window/extensions/embedding/SplitInfo$Token;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitInfo;->mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    .line 57
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    .line 58
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 59
    iput-object p4, p0, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    .line 60
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 111
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 112
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/SplitInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 113
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/SplitInfo;

    .line 114
    .local v1, "that":Landroidx/window/extensions/embedding/SplitInfo;
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/SplitAttributes;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitInfo;->mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitInfo;->mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/ActivityStack;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitInfo;->mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    .line 115
    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/ActivityStack;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    iget-object v4, v1, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    .line 116
    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/SplitInfo$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    goto :goto_37

    :cond_36
    move v0, v2

    .line 114
    :goto_37
    return v0
.end method

.method public getPrimaryActivityStack()Landroidx/window/extensions/embedding/ActivityStack;
    .registers 2

    .line 64
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    return-object v0
.end method

.method public getSecondaryActivityStack()Landroidx/window/extensions/embedding/ActivityStack;
    .registers 2

    .line 69
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    return-object v0
.end method

.method public getSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 91
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v0
.end method

.method public getSplitInfoToken()Landroidx/window/extensions/embedding/SplitInfo$Token;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 106
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    return-object v0
.end method

.method public getSplitRatio()F
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 79
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v0

    .line 80
    .local v0, "splitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    instance-of v1, v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-eqz v1, :cond_12

    .line 81
    move-object v1, v0

    check-cast v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->getRatio()F

    move-result v1

    return v1

    .line 83
    :cond_12
    const/4 v1, 0x0

    return v1
.end method

.method public getToken()Landroid/os/IBinder;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x5
        level = 0x3
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 99
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitInfo$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 121
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitInfo;->mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/ActivityStack;->hashCode()I

    move-result v0

    .line 122
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/ActivityStack;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 123
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitAttributes;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 124
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitInfo$Token;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 125
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SplitInfo{mPrimaryActivityStack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitInfo;->mPrimaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSecondaryActivityStack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSecondaryActivityStack:Landroidx/window/extensions/embedding/ActivityStack;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSplitAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitInfo;->mSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitInfo;->mToken:Landroidx/window/extensions/embedding/SplitInfo$Token;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
