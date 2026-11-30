.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
.super Ljava/lang/Object;
.source "SessionStatus.java"


# instance fields
.field private mAppPackageName:Ljava/lang/String;

.field private mProtocolName:Ljava/lang/String;

.field private final mReasonCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionToken:I

.field private final mState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 122
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 123
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mReasonCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 124
    const-string v0, "UnknownPackageName"

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mAppPackageName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 125
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mSessionToken:I

    .line 126
    const-string v0, "UnknownProtocolName"

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mProtocolName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;
    .registers 10

    .line 159
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 160
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 161
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mReasonCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 162
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mAppPackageName:Ljava/lang/String;

    iget v6, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mSessionToken:I

    iget-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mProtocolName:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus;-><init>(JIILjava/lang/String;ILjava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$1;)V

    return-object v0
.end method

.method public setAppPackageName(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mAppPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public setProtocolName(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
    .registers 2

    .line 154
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mProtocolName:Ljava/lang/String;

    return-object p0
.end method

.method public setReasonCode(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
    .registers 3

    .line 139
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mReasonCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
    .registers 4

    .line 129
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessiontoken(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
    .registers 2

    .line 149
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mSessionToken:I

    return-object p0
.end method

.method public setState(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/SessionStatus$Builder;->mState:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
