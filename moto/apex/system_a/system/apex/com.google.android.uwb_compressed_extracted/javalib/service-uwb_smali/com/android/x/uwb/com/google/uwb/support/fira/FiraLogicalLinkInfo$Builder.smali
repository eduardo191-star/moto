.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;
.super Ljava/lang/Object;
.source "FiraLogicalLinkInfo.java"


# instance fields
.field private final mLogicalLinkConnectId:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;->mLogicalLinkConnectId:I

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;
    .registers 3

    .line 89
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$Builder;->mLogicalLinkConnectId:I

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;-><init>(ILcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo$1;)V

    return-object v0
.end method
