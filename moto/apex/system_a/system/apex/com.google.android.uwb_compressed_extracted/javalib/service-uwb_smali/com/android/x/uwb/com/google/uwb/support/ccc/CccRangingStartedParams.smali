.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;
.super Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;
.source "CccRangingStartedParams.java"


# instance fields
.field private final mHopModeKey:I

.field private final mRanMultiplier:I

.field private final mStartingStsIndex:I

.field private final mSyncCodeIndex:I

.field private final mUwbTime0:J


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)V
    .registers 4

    .line 52
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;-><init>()V

    .line 53
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mStartingStsIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mStartingStsIndex:I

    .line 54
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mUwbTime0:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mUwbTime0:J

    .line 55
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mHopModeKey:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mHopModeKey:I

    .line 56
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mSyncCodeIndex:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mSyncCodeIndex:I

    .line 57
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->mRanMultiplier:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->access$400(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mRanMultiplier:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$1;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;)V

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

    .line 67
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 68
    const-string v1, "starting_sts_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mStartingStsIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 69
    const-string v1, "uwb_time_0"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mUwbTime0:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 70
    const-string v1, "hop_mode_key"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mHopModeKey:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 71
    const-string v1, "sync_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mSyncCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 72
    const-string v1, "ran_multiplier"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;->mRanMultiplier:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
