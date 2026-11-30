.class public final Landroid/net/wifi/WifiConnectedSessionInfo$Builder;
.super Ljava/lang/Object;
.source "WifiConnectedSessionInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiConnectedSessionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mIsCarrierNetwork:Z

.field private blacklist mIsPreEvaluationActive:Z

.field private blacklist mIsUserSelected:Z

.field private final blacklist mSessionId:I


# direct methods
.method public constructor whitelist <init>(I)V
    .registers 3
    .param p1, "sessionId"    # I

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsUserSelected:Z

    .line 53
    iput-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsPreEvaluationActive:Z

    .line 54
    iput-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsCarrierNetwork:Z

    .line 58
    iput p1, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mSessionId:I

    .line 59
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/WifiConnectedSessionInfo;
    .registers 7

    .line 91
    new-instance v0, Landroid/net/wifi/WifiConnectedSessionInfo;

    iget v1, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mSessionId:I

    iget-boolean v2, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsUserSelected:Z

    iget-boolean v3, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsPreEvaluationActive:Z

    iget-boolean v4, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsCarrierNetwork:Z

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/WifiConnectedSessionInfo;-><init>(IZZZLandroid/net/wifi/WifiConnectedSessionInfo-IA;)V

    return-object v0
.end method

.method public blacklist setCarrierNetwork(Z)Landroid/net/wifi/WifiConnectedSessionInfo$Builder;
    .registers 2
    .param p1, "isCarrierNetwork"    # Z

    .line 85
    iput-boolean p1, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsCarrierNetwork:Z

    .line 86
    return-object p0
.end method

.method public blacklist setPreEvaluationActive(Z)Landroid/net/wifi/WifiConnectedSessionInfo$Builder;
    .registers 2
    .param p1, "isPreEvaluationActive"    # Z

    .line 74
    iput-boolean p1, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsPreEvaluationActive:Z

    .line 75
    return-object p0
.end method

.method public whitelist setUserSelected(Z)Landroid/net/wifi/WifiConnectedSessionInfo$Builder;
    .registers 2
    .param p1, "isUserSelected"    # Z

    .line 63
    iput-boolean p1, p0, Landroid/net/wifi/WifiConnectedSessionInfo$Builder;->mIsUserSelected:Z

    .line 64
    return-object p0
.end method
