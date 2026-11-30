.class public final Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
.super Landroidx/window/util/BaseDataProducer;
.source "DeviceStateManagerFoldingFeatureProducer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/window/util/BaseDataProducer<",
        "Ljava/util/List<",
        "Landroidx/window/common/CommonFoldingFeature;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

.field private final mDeviceStateCallback:Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;

.field private final mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

.field private final mIsHalfOpenedSupported:Z

.field private final mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

.field private mSupportedStates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/devicestate/DeviceState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$GB0hfZ-lxAe8HsA-zP_T0uLXh8Q(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->calculateFoldingFeature(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JVS6m01xAnoohJTixZI3fIFxIvY(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/util/function/Consumer;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->lambda$getData$0(Ljava/util/function/Consumer;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LAGjBxBM6Q2r76dEXoW0YDvxXnY(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->notifyFoldingFeatureChange(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmRawFoldSupplier(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)Landroidx/window/common/RawFoldingFeatureProducer;
    .registers 1

    iget-object p0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentDeviceState(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Landroid/hardware/devicestate/DeviceState;)V
    .registers 2

    iput-object p1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyFoldingFeatureChange(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->notifyFoldingFeatureChange(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 53
    nop

    .line 54
    const-class v0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->TAG:Ljava/lang/String;

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/window/common/RawFoldingFeatureProducer;Landroid/hardware/devicestate/DeviceStateManager;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rawFoldSupplier"    # Landroidx/window/common/RawFoldingFeatureProducer;
    .param p3, "deviceStateManager"    # Landroid/hardware/devicestate/DeviceStateManager;

    .line 96
    invoke-direct {p0}, Landroidx/window/util/BaseDataProducer;-><init>()V

    .line 62
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

    .line 74
    new-instance v0, Landroid/hardware/devicestate/DeviceState;

    new-instance v1, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;

    const/4 v2, -0x1

    const-string v3, "INVALID"

    invoke-direct {v1, v2, v3}, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;-><init>(ILjava/lang/String;)V

    .line 76
    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->build()Landroid/hardware/devicestate/DeviceState$Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/hardware/devicestate/DeviceState;-><init>(Landroid/hardware/devicestate/DeviceState$Configuration;)V

    iput-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

    .line 85
    new-instance v0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;

    invoke-direct {v0, p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$1;-><init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    iput-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateCallback:Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;

    .line 97
    iput-object p2, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    .line 98
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 99
    const v1, 0x107004a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 100
    .local v0, "deviceStatePosturePairs":[Ljava/lang/String;
    invoke-virtual {p3}, Landroid/hardware/devicestate/DeviceStateManager;->getSupportedDeviceStates()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mSupportedStates:Ljava/util/List;

    .line 101
    const/4 v1, 0x0

    .line 102
    .local v1, "isHalfOpenedSupported":Z
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_3b
    if-ge v4, v2, :cond_6a

    aget-object v5, v0, v4

    .line 103
    .local v5, "deviceStatePosturePair":Ljava/lang/String;
    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 104
    .local v6, "deviceStatePostureMapping":[Ljava/lang/String;
    array-length v7, v6

    const/4 v8, 0x2

    if-eq v7, v8, :cond_4a

    .line 109
    goto :goto_67

    .line 115
    :cond_4a
    :try_start_4a
    aget-object v7, v6, v3

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 116
    .local v7, "deviceState":I
    const/4 v9, 0x1

    aget-object v10, v6, v9

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_57
    .catch Ljava/lang/NumberFormatException; {:try_start_4a .. :try_end_57} :catch_65

    .line 124
    .local v10, "posture":I
    nop

    .line 125
    if-nez v1, :cond_5e

    if-ne v10, v8, :cond_5d

    goto :goto_5e

    :cond_5d
    move v9, v3

    :cond_5e
    :goto_5e
    move v1, v9

    .line 127
    iget-object v8, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

    invoke-virtual {v8, v7, v10}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_67

    .line 117
    .end local v7    # "deviceState":I
    .end local v10    # "posture":I
    :catch_65
    move-exception v7

    .line 123
    .local v7, "e":Ljava/lang/NumberFormatException;
    nop

    .line 102
    .end local v5    # "deviceStatePosturePair":Ljava/lang/String;
    .end local v6    # "deviceStatePostureMapping":[Ljava/lang/String;
    .end local v7    # "e":Ljava/lang/NumberFormatException;
    :goto_67
    add-int/lit8 v4, v4, 0x1

    goto :goto_3b

    .line 129
    :cond_6a
    iput-boolean v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mIsHalfOpenedSupported:Z

    .line 130
    iget-object v2, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-lez v2, :cond_83

    .line 131
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/devicestate/DeviceStateManager;

    .line 132
    invoke-virtual {p1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    iget-object v4, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateCallback:Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;

    invoke-virtual {v2, v3, v4}, Landroid/hardware/devicestate/DeviceStateManager;->registerCallback(Ljava/util/concurrent/Executor;Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;)V

    .line 134
    :cond_83
    return-void
.end method

.method private calculateFoldingFeature(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p1, "displayFeaturesString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;"
        }
    .end annotation

    .line 239
    invoke-direct {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->currentHingeState()I

    move-result v0

    invoke-static {p1, v0}, Landroidx/window/common/CommonFoldingFeature;->parseListFromString(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private currentHingeState()I
    .registers 6

    .line 245
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

    iget-object v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceState;->getIdentifier()I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 248
    .local v0, "posture":I
    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_1f

    .line 249
    iget-object v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

    iget-object v3, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

    iget-object v4, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mSupportedStates:Ljava/util/List;

    .line 250
    invoke-static {v3, v4}, Landroid/hardware/devicestate/DeviceStateUtil;->calculateBaseStateIdentifier(Landroid/hardware/devicestate/DeviceState;Ljava/util/List;)I

    move-result v3

    .line 249
    invoke-virtual {v1, v3, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 254
    :cond_1f
    return v0
.end method

.method private isCurrentStateValid()Z
    .registers 3

    .line 160
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mDeviceStateToPostureMap:Landroid/util/SparseIntArray;

    iget-object v1, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceState;->getIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private synthetic lambda$getData$0(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .registers 4
    .param p1, "storeFeaturesConsumer"    # Ljava/util/function/Consumer;
    .param p2, "displayFeaturesString"    # Ljava/lang/String;

    .line 219
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_12

    .line 222
    :cond_f
    invoke-direct {p0, p1, p2}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->runCallbackWhenValidState(Ljava/util/function/Consumer;Ljava/lang/String;)V

    .line 224
    :goto_12
    return-void
.end method

.method private notifyFoldingFeatureChange(Ljava/lang/String;)V
    .registers 3
    .param p1, "displayFeaturesString"    # Ljava/lang/String;

    .line 228
    invoke-direct {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->isCurrentStateValid()Z

    move-result v0

    if-nez v0, :cond_7

    .line 229
    return-void

    .line 231
    :cond_7
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->notifyDataChanged(Ljava/lang/Object;)V

    goto :goto_1d

    .line 234
    :cond_16
    invoke-direct {p0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->calculateFoldingFeature(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->notifyDataChanged(Ljava/lang/Object;)V

    .line 236
    :goto_1d
    return-void
.end method

.method private runCallbackWhenValidState(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .registers 4
    .param p2, "displayFeaturesString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 142
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;>;"
    invoke-direct {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->isCurrentStateValid()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 143
    invoke-direct {p0, p2}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->calculateFoldingFeature(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_16

    .line 146
    :cond_e
    new-instance v0, Landroidx/window/util/AcceptOnceConsumer;

    invoke-direct {v0, p0, p1}, Landroidx/window/util/AcceptOnceConsumer;-><init>(Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;Ljava/util/function/Consumer;)V

    .line 148
    .local v0, "singleRunCallback":Landroidx/window/util/AcceptOnceConsumer;, "Landroidx/window/util/AcceptOnceConsumer<Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;>;"
    invoke-virtual {p0, v0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->addDataChangedCallback(Ljava/util/function/Consumer;)V

    .line 150
    .end local v0    # "singleRunCallback":Landroidx/window/util/AcceptOnceConsumer;, "Landroidx/window/util/AcceptOnceConsumer<Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;>;"
    :goto_16
    return-void
.end method


# virtual methods
.method public getCurrentData()Ljava/util/Optional;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;>;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    invoke-virtual {v0}, Landroidx/window/common/RawFoldingFeatureProducer;->getCurrentData()Ljava/util/Optional;

    move-result-object v0

    .line 180
    .local v0, "displayFeaturesString":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/String;>;"
    invoke-direct {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->isCurrentStateValid()Z

    move-result v1

    if-nez v1, :cond_11

    .line 181
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    return-object v1

    .line 183
    :cond_11
    new-instance v1, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda1;-><init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    return-object v1
.end method

.method public getData(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;>;)V"
        }
    .end annotation

    .line 218
    .local p1, "storeFeaturesConsumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;>;"
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    new-instance v1, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda2;-><init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;Ljava/util/function/Consumer;)V

    invoke-virtual {v0, v1}, Landroidx/window/common/RawFoldingFeatureProducer;->getData(Ljava/util/function/Consumer;)V

    .line 225
    return-void
.end method

.method public getFoldsWithUnknownState()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    invoke-virtual {v0}, Landroidx/window/common/RawFoldingFeatureProducer;->getCurrentData()Ljava/util/Optional;

    move-result-object v0

    .line 196
    .local v0, "optionalFoldingFeatureString":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/String;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 197
    nop

    .line 198
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 197
    const/4 v2, -0x1

    invoke-static {v1, v2}, Landroidx/window/common/CommonFoldingFeature;->parseListFromString(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 201
    :cond_19
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public isHalfOpenedSupported()Z
    .registers 2

    .line 209
    iget-boolean v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mIsHalfOpenedSupported:Z

    return v0
.end method

.method protected onListenersChanged()V
    .registers 5

    .line 165
    invoke-super {p0}, Landroidx/window/util/BaseDataProducer;->onListenersChanged()V

    .line 166
    invoke-virtual {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->hasListeners()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 167
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    new-instance v1, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda0;-><init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    invoke-virtual {v0, v1}, Landroidx/window/common/RawFoldingFeatureProducer;->addDataChangedCallback(Ljava/util/function/Consumer;)V

    goto :goto_31

    .line 169
    :cond_14
    new-instance v0, Landroid/hardware/devicestate/DeviceState;

    new-instance v1, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;

    const/4 v2, -0x1

    const-string v3, "INVALID"

    invoke-direct {v1, v2, v3}, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;-><init>(ILjava/lang/String;)V

    .line 171
    invoke-virtual {v1}, Landroid/hardware/devicestate/DeviceState$Configuration$Builder;->build()Landroid/hardware/devicestate/DeviceState$Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/hardware/devicestate/DeviceState;-><init>(Landroid/hardware/devicestate/DeviceState$Configuration;)V

    iput-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mCurrentDeviceState:Landroid/hardware/devicestate/DeviceState;

    .line 172
    iget-object v0, p0, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->mRawFoldSupplier:Landroidx/window/common/RawFoldingFeatureProducer;

    new-instance v1, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer$$ExternalSyntheticLambda0;-><init>(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V

    invoke-virtual {v0, v1}, Landroidx/window/common/RawFoldingFeatureProducer;->removeDataChangedCallback(Ljava/util/function/Consumer;)V

    .line 174
    :goto_31
    return-void
.end method
