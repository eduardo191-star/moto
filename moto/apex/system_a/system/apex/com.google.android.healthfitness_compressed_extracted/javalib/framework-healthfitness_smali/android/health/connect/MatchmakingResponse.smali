.class public final Landroid/health/connect/MatchmakingResponse;
.super Ljava/lang/Object;
.source "MatchmakingResponse.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/MatchmakingResponse$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/MatchmakingResponse;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mIsMatchmakingPossible:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 66
    new-instance v0, Landroid/health/connect/MatchmakingResponse$1;

    invoke-direct {v0}, Landroid/health/connect/MatchmakingResponse$1;-><init>()V

    sput-object v0, Landroid/health/connect/MatchmakingResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-direct {p0, v0}, Landroid/health/connect/MatchmakingResponse;-><init>(Z)V

    .line 53
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/MatchmakingResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/MatchmakingResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Z)V
    .registers 2
    .param p1, "isMatchmakingPossible"    # Z

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-boolean p1, p0, Landroid/health/connect/MatchmakingResponse;->mIsMatchmakingPossible:Z

    .line 44
    return-void
.end method

.method synthetic constructor blacklist <init>(ZLandroid/health/connect/MatchmakingResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/MatchmakingResponse;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 81
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 82
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_1e

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_1e

    .line 83
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/health/connect/MatchmakingResponse;

    .line 84
    .local v2, "that":Landroid/health/connect/MatchmakingResponse;
    iget-boolean v3, p0, Landroid/health/connect/MatchmakingResponse;->mIsMatchmakingPossible:Z

    iget-boolean v4, v2, Landroid/health/connect/MatchmakingResponse;->mIsMatchmakingPossible:Z

    if-ne v3, v4, :cond_1c

    goto :goto_1d

    :cond_1c
    move v0, v1

    :goto_1d
    return v0

    .line 82
    .end local v2    # "that":Landroid/health/connect/MatchmakingResponse;
    :cond_1e
    :goto_1e
    return v1
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 89
    iget-boolean v0, p0, Landroid/health/connect/MatchmakingResponse;->mIsMatchmakingPossible:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    return v0
.end method

.method public whitelist isMatchmakingPossible()Z
    .registers 2

    .line 48
    iget-boolean v0, p0, Landroid/health/connect/MatchmakingResponse;->mIsMatchmakingPossible:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 62
    iget-boolean v0, p0, Landroid/health/connect/MatchmakingResponse;->mIsMatchmakingPossible:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    return-void
.end method
