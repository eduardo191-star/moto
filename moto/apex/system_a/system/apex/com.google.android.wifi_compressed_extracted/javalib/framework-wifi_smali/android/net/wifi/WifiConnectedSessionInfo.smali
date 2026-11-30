.class public final Landroid/net/wifi/WifiConnectedSessionInfo;
.super Ljava/lang/Object;
.source "WifiConnectedSessionInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/WifiConnectedSessionInfo$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/WifiConnectedSessionInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mIsCarrierNetwork:Z

.field private final blacklist mIsPreEvaluationActive:Z

.field private final blacklist mIsUserSelected:Z

.field private final blacklist mSessionId:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 120
    new-instance v0, Landroid/net/wifi/WifiConnectedSessionInfo$1;

    invoke-direct {v0}, Landroid/net/wifi/WifiConnectedSessionInfo$1;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiConnectedSessionInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IZZZ)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "isUserSelected"    # Z
    .param p3, "isPreEvaluationActive"    # Z
    .param p4, "isCarrierNetwork"    # Z

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mSessionId:I

    .line 44
    iput-boolean p2, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsUserSelected:Z

    .line 45
    iput-boolean p3, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsPreEvaluationActive:Z

    .line 46
    iput-boolean p4, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsCarrierNetwork:Z

    .line 47
    return-void
.end method

.method synthetic constructor blacklist <init>(IZZZLandroid/net/wifi/WifiConnectedSessionInfo-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/wifi/WifiConnectedSessionInfo;-><init>(IZZZ)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getSessionId()I
    .registers 2

    .line 134
    iget v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mSessionId:I

    return v0
.end method

.method public blacklist isCarrierNetwork()Z
    .registers 2

    .line 155
    iget-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsCarrierNetwork:Z

    return v0
.end method

.method public blacklist isPreEvaluationActive()Z
    .registers 2

    .line 145
    iget-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsPreEvaluationActive:Z

    return v0
.end method

.method public whitelist isUserSelected()Z
    .registers 2

    .line 139
    iget-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsUserSelected:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 111
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 112
    .local v0, "sb":Ljava/lang/StringBuffer;
    const-string v1, "mSessionId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 113
    const-string v2, ", mIsUserSelected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsUserSelected:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 114
    const-string v2, ", mIsPreEvaluationActive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsPreEvaluationActive:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 115
    const-string v2, ", mIsCarrierNetwork: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsCarrierNetwork:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    .line 116
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 103
    iget v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mSessionId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    iget-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsUserSelected:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 105
    iget-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsPreEvaluationActive:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 106
    iget-boolean v0, p0, Landroid/net/wifi/WifiConnectedSessionInfo;->mIsCarrierNetwork:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 107
    return-void
.end method
