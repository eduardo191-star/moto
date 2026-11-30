.class public Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;
.super Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;
.source "MtkSubscriptionDatabaseManager.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MTK_SDM"

.field private static final blacklist MTK_SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final blacklist MTK_SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/util/function/TriConsumer<",
            "Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$Vh0qWuPB-3hWw9ydJb1wiKx9nLg(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->setEnhancedVonrShowUiEnabled(II)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 5

    .line 59
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/util/Map$Entry;

    new-instance v2, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v3, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda1;-><init>()V

    const-string v4, "vonr_ui_enabled"

    invoke-direct {v2, v4, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v1}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->MTK_SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;

    .line 66
    new-array v0, v0, [Ljava/util/Map$Entry;

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {v1, v4, v2}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v3

    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->MTK_SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p4, "callback"    # Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    .line 74
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V

    .line 75
    return-void
.end method

.method static synthetic blacklist lambda$setEnhancedVonrShowUiEnabled$0(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;Ljava/lang/Integer;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 4
    .param p0, "builder"    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .param p1, "value"    # Ljava/lang/Integer;

    .line 129
    move-object v0, p0

    check-cast v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;

    .line 130
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->setEnhancedVonrShowUiEnabled(I)Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;

    move-result-object v0

    .line 129
    return-object v0
.end method

.method private blacklist setEnhancedVonrShowUiEnabled(II)V
    .registers 6
    .param p1, "subId"    # I
    .param p2, "isEnhancedVonrShowUiEnabled"    # I

    .line 126
    nop

    .line 127
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager$$ExternalSyntheticLambda0;-><init>()V

    .line 126
    const-string v2, "vonr_ui_enabled"

    invoke-virtual {p0, p1, v2, v0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    .line 132
    return-void
.end method


# virtual methods
.method protected blacklist createSubscriptionInfoFromCursor(Landroid/database/Cursor;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 5
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 85
    invoke-super {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->createSubscriptionInfoFromCursor(Landroid/database/Cursor;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    .line 86
    .local v0, "subInfo":Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    new-instance v1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    .line 88
    const-string v2, "vonr_ui_enabled"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->setEnhancedVonrShowUiEnabled(I)Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;

    move-result-object v1

    .line 90
    .local v1, "builder":Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v2

    return-object v2
.end method

.method protected blacklist getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .param p1, "subInfo"    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .param p2, "columnName"    # Ljava/lang/String;

    .line 96
    sget-object v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->MTK_SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    instance-of v0, p1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;

    if-eqz v0, :cond_1c

    .line 98
    sget-object v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->MTK_SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/function/Function;

    move-object v1, p1

    check-cast v1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal;

    .line 99
    invoke-interface {v0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 98
    return-object v0

    .line 101
    :cond_1c
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 3
    .param p1, "subInfo"    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    .line 80
    new-instance v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;

    invoke-direct {v0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionInfoInternal$Builder;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-object v0
.end method

.method public blacklist setSubscriptionProperty(ILjava/lang/String;Ljava/lang/Object;)V
    .registers 8
    .param p1, "subId"    # I
    .param p2, "columnName"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->MTK_SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 111
    instance-of v0, p3, Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 112
    move-object v0, p3

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .local v0, "intValue":I
    goto :goto_1f

    .line 113
    .end local v0    # "intValue":I
    :cond_14
    instance-of v0, p3, Ljava/lang/Integer;

    if-eqz v0, :cond_33

    .line 114
    move-object v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 119
    .restart local v0    # "intValue":I
    :goto_1f
    sget-object v1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;->MTK_SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/util/function/TriConsumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, p0, v2, v3}, Lcom/android/internal/util/function/TriConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 120
    .end local v0    # "intValue":I
    goto :goto_63

    .line 116
    :cond_33
    new-instance v0, Ljava/lang/ClassCastException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "columnName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", cannot cast "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 117
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to integer."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_60
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/Object;)V

    .line 123
    :goto_63
    return-void
.end method
