.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;
.super Ljava/lang/Object;
.source "FiraHybridSessionControllerConfig.java"


# instance fields
.field private final mEndSlotIndex:S

.field private final mMacAddress:Landroid/uwb/UwbAddress;

.field private final mMessageControl:B

.field private final mSessionId:I

.field private final mStartSlotIndex:S


# direct methods
.method public constructor <init>(ISSBLandroid/uwb/UwbAddress;)V
    .registers 6

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 198
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mSessionId:I

    .line 199
    iput-short p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mStartSlotIndex:S

    .line 200
    iput-short p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mEndSlotIndex:S

    .line 201
    iput-byte p4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mMessageControl:B

    .line 202
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mMacAddress:Landroid/uwb/UwbAddress;

    return-void
.end method


# virtual methods
.method public getEndSlotIndex()S
    .registers 1

    .line 216
    iget-short p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mEndSlotIndex:S

    return p0
.end method

.method public getMacAddress()Landroid/uwb/UwbAddress;
    .registers 1

    .line 224
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mMacAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getMessageControl()B
    .registers 1

    .line 220
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mMessageControl:B

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 206
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mSessionId:I

    return p0
.end method

.method public getStartSlotIndex()S
    .registers 1

    .line 211
    iget-short p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraHybridSessionControllerConfig$FiraHybridSessionPhaseList;->mStartSlotIndex:S

    return p0
.end method
