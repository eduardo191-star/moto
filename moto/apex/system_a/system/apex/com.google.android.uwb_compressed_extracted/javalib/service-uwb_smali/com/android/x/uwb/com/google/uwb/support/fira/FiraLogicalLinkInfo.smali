.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraLogicalLinkInfo.java"


# instance fields
.field private final mLogicalLinkConnectId:I


# direct methods
.method private constructor <init>(I)V
    .registers 2

    .line 34
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 35
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->mLogicalLinkConnectId:I

    return-void
.end method

.method synthetic constructor <init>(ILcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$1;)V
    .registers 3

    .line 26
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;-><init>(I)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;
    .registers 3

    .line 55
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 59
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 61
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;

    move-result-object p0

    return-object p0

    .line 64
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 56
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;
    .registers 3

    .line 69
    const-string v0, "logical_link_connect_id"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 70
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;-><init>(I)V

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getLogicalLinkConnectId()I
    .registers 1

    .line 39
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->mLogicalLinkConnectId:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 3

    .line 49
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 50
    const-string v1, "logical_link_connect_id"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->mLogicalLinkConnectId:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
