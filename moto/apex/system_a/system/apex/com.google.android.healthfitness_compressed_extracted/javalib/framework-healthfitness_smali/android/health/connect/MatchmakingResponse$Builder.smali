.class public final Landroid/health/connect/MatchmakingResponse$Builder;
.super Ljava/lang/Object;
.source "MatchmakingResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/MatchmakingResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mIsMatchmakingPossible:Z


# direct methods
.method public constructor whitelist <init>(Z)V
    .registers 2
    .param p1, "isMatchmakingPossible"    # Z

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-boolean p1, p0, Landroid/health/connect/MatchmakingResponse$Builder;->mIsMatchmakingPossible:Z

    .line 104
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/MatchmakingResponse;
    .registers 4

    .line 109
    new-instance v0, Landroid/health/connect/MatchmakingResponse;

    iget-boolean v1, p0, Landroid/health/connect/MatchmakingResponse$Builder;->mIsMatchmakingPossible:Z

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/health/connect/MatchmakingResponse;-><init>(ZLandroid/health/connect/MatchmakingResponse-IA;)V

    return-object v0
.end method

.method public whitelist setMatchmakingPossible(Z)Landroid/health/connect/MatchmakingResponse$Builder;
    .registers 2
    .param p1, "isMatchmakingPossible"    # Z

    .line 115
    iput-boolean p1, p0, Landroid/health/connect/MatchmakingResponse$Builder;->mIsMatchmakingPossible:Z

    .line 116
    return-object p0
.end method
