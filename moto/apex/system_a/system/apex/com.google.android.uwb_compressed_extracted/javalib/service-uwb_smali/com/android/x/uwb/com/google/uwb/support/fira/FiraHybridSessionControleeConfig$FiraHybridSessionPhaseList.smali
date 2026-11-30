.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;
.super Ljava/lang/Object;
.source "FiraHybridSessionControleeConfig.java"


# instance fields
.field private final mSessionHandle:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;->mSessionHandle:I

    return-void
.end method


# virtual methods
.method public getSessionHandle()I
    .registers 1

    .line 164
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControleeConfig$FiraHybridSessionPhaseList;->mSessionHandle:I

    return p0
.end method
