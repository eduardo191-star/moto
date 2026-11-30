.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroRangingStartedParams.java"


# instance fields
.field private final mHopModeKey:I

.field private final mRanMultiplier:I

.field private final mStartingStsIndex:I

.field private final mSyncCodeIndex:I

.field private final mUwbTime0:J


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)V
    .registers 4

    .line 55
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 56
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mStartingStsIndex:I

    .line 57
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mUwbTime0:J

    .line 58
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mHopModeKey:I

    .line 59
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mSyncCodeIndex:I

    .line 60
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->access$400(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mRanMultiplier:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$1;)V
    .registers 3

    .line 39
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;)V

    return-void
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 70
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 71
    const-string v1, "starting_sts_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mStartingStsIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 72
    const-string v1, "uwb_time_0"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mUwbTime0:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 73
    const-string v1, "hop_mode_key"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mHopModeKey:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 74
    const-string v1, "sync_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mSyncCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 75
    const-string v1, "ran_multiplier"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
