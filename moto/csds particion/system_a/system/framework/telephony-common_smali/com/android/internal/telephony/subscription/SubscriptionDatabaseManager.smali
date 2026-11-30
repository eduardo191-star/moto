.class public Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;
.super Landroid/os/Handler;
.source "SubscriptionDatabaseManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;
    }
.end annotation


# static fields
.field private static final blacklist DEPRECATED_DATABASE_COLUMNS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist GROUP_SHARING_COLUMNS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final blacklist SUBSCRIPTION_SET_BYTE_ARRAY_METHOD_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/util/function/TriConsumer<",
            "Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;",
            "Ljava/lang/Integer;",
            "[B>;>;"
        }
    .end annotation
.end field

.field private static final blacklist SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/util/function/TriConsumer<",
            "Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final blacklist SUBSCRIPTION_SET_STRING_METHOD_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/internal/util/function/TriConsumer<",
            "Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAllSubscriptionInfoInternalCache:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mReadWriteLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mAsyncMode:Z

.field private final blacklist mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDatabaseInitialized:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mUiccController:Lcom/android/internal/telephony/uicc/UiccController;


# direct methods
.method public static synthetic blacklist $r8$lambda$6SMw0FrEsILe8qSLbi1l_fv99kw(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$loadDatabaseInternal$8(Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9xjbwcqkE8t6EZ4Q_Vh2d8IXZLI(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$writeDatabaseAndCacheHelper$3(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$EGcXLSTHJi4mL_8AsqP6LDJutEo(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$dump$11(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$FBzoh4DIt5N1bjAxCtEq9MMpE-4(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$updateSubscription$5(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$J9DtxZxbdR6PUi7UUsn7-ukR49E(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$initializeDatabase$9()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$KgSES8pz5Y6qvSemNC6VsN6y4Ug(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;ILandroid/content/ContentValues;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$updateDatabase$2(ILandroid/content/ContentValues;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$U2i2S50S6HdK6GMJkORMcA18h2w(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$removeSubscriptionInfo$1(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$VVXvDmib5td0qdHpZQZEs9_nwi4(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$loadDatabaseInternal$7(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$X-XowyHCSF5CToBJ4D9PLE152mM(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$setGroupDisabled$6(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_MItkPg7yoTJI8UO2V5poP-yA4o(Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$getSubscriptionInfoInternalByIccId$10(Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$cA5JcGLcEy2fDiz3abEi_suhPmw(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$insertSubscriptionInfo$0(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$uFmcp_ZwUqTyVq6DkcHXAvJobAM(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;IZLcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;Landroid/content/ContentValues;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p9}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->lambda$writeDatabaseAndCacheHelper$4(IZLcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;Landroid/content/ContentValues;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 23

    const/16 v0, 0x43

    .line 95
    new-array v0, v0, [Ljava/util/Map$Entry;

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda57;

    invoke-direct {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda57;-><init>()V

    const-string v3, "_id"

    invoke-direct {v1, v3, v2}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v3, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda101;

    invoke-direct {v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda101;-><init>()V

    const-string v4, "icc_id"

    invoke-direct {v1, v4, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v5, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda112;

    invoke-direct {v5}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda112;-><init>()V

    const-string v6, "sim_id"

    invoke-direct {v1, v6, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x2

    aput-object v1, v0, v5

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v7, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda123;

    invoke-direct {v7}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda123;-><init>()V

    const-string v8, "display_name"

    invoke-direct {v1, v8, v7}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x3

    aput-object v1, v0, v7

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v8, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda134;

    invoke-direct {v8}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda134;-><init>()V

    const-string v9, "carrier_name"

    invoke-direct {v1, v9, v8}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x4

    aput-object v1, v0, v8

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v9, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda145;

    invoke-direct {v9}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda145;-><init>()V

    const-string v10, "name_source"

    invoke-direct {v1, v10, v9}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v9, 0x5

    aput-object v1, v0, v9

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v10, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda156;

    invoke-direct {v10}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda156;-><init>()V

    const-string v11, "color"

    invoke-direct {v1, v11, v10}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v10, 0x6

    aput-object v1, v0, v10

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v11, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda167;

    invoke-direct {v11}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda167;-><init>()V

    const-string v12, "number"

    invoke-direct {v1, v12, v11}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x7

    aput-object v1, v0, v11

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v12, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda178;

    invoke-direct {v12}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda178;-><init>()V

    const-string v13, "data_roaming"

    invoke-direct {v1, v13, v12}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v12, 0x8

    aput-object v1, v0, v12

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v13, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda189;

    invoke-direct {v13}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda189;-><init>()V

    const-string v14, "mcc_string"

    invoke-direct {v1, v14, v13}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v13, 0x9

    aput-object v1, v0, v13

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda68;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda68;-><init>()V

    const-string v15, "mnc_string"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xa

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda79;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda79;-><init>()V

    const-string v14, "ehplmns"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xb

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda90;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda90;-><init>()V

    const-string v14, "hplmns"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xc

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda94;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda94;-><init>()V

    const-string v14, "is_embedded"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xd

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda95;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda95;-><init>()V

    const-string v14, "card_id"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xe

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda96;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda96;-><init>()V

    const-string v14, "access_rules"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xf

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda97;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda97;-><init>()V

    const-string v14, "access_rules_from_carrier_configs"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x10

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda98;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda98;-><init>()V

    const-string v14, "is_removable"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x11

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda99;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda99;-><init>()V

    const-string v14, "enable_cmas_extreme_threat_alerts"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x12

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda100;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda100;-><init>()V

    const-string v14, "enable_cmas_severe_threat_alerts"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x13

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v15, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda102;

    invoke-direct {v15}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda102;-><init>()V

    const-string v14, "enable_cmas_amber_alerts"

    invoke-direct {v1, v14, v15}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x14

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda103;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda103;-><init>()V

    const-string v15, "enable_emergency_alerts"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x15

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda104;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda104;-><init>()V

    const-string v15, "alert_sound_duration"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x16

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda105;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda105;-><init>()V

    const-string v15, "alert_reminder_interval"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x17

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda106;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda106;-><init>()V

    const-string v15, "enable_alert_vibrate"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x18

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda107;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda107;-><init>()V

    const-string v15, "enable_alert_speech"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x19

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda108;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda108;-><init>()V

    const-string v15, "enable_etws_test_alerts"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x1a

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda109;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda109;-><init>()V

    const-string v15, "enable_channel_50_alerts"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x1b

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda110;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda110;-><init>()V

    const-string v15, "enable_cmas_test_alerts"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x1c

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda111;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda111;-><init>()V

    const-string v15, "show_cmas_opt_out_dialog"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x1d

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda113;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda113;-><init>()V

    const-string v15, "volte_vt_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x1e

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda114;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda114;-><init>()V

    const-string v15, "vt_ims_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x1f

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda115;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda115;-><init>()V

    const-string v15, "wfc_ims_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x20

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda116;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda116;-><init>()V

    const-string v15, "wfc_ims_mode"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x21

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda117;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda117;-><init>()V

    const-string v15, "wfc_ims_roaming_mode"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x22

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda118;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda118;-><init>()V

    const-string v15, "wfc_ims_roaming_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x23

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda119;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda119;-><init>()V

    const-string v15, "is_opportunistic"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x24

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda120;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda120;-><init>()V

    const-string v15, "group_uuid"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x25

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda121;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda121;-><init>()V

    const-string v15, "iso_country_code"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x26

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda122;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda122;-><init>()V

    const-string v15, "carrier_id"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x27

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda124;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda124;-><init>()V

    const-string v15, "profile_class"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x28

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda125;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda125;-><init>()V

    const-string v15, "subscription_type"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x29

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda126;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda126;-><init>()V

    const-string v15, "group_owner"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x2a

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda127;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda127;-><init>()V

    const-string v15, "enabled_mobile_data_policies"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x2b

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda128;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda128;-><init>()V

    const-string v15, "imsi"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x2c

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda129;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda129;-><init>()V

    const-string v15, "uicc_applications_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x2d

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda130;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda130;-><init>()V

    const-string v15, "ims_rcs_uce_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x2e

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda131;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda131;-><init>()V

    const-string v15, "cross_sim_calling_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x2f

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda132;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda132;-><init>()V

    const-string v15, "rcs_config"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x30

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda133;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda133;-><init>()V

    const-string v15, "allowed_network_types_for_reasons"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x31

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda135;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda135;-><init>()V

    const-string v15, "d2d_sharing_status"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x32

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda136;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda136;-><init>()V

    const-string v15, "voims_opt_in_status"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x33

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda137;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda137;-><init>()V

    const-string v15, "d2d_sharing_contacts"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x34

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda138;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda138;-><init>()V

    const-string v15, "nr_advanced_calling_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x35

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda139;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda139;-><init>()V

    const-string v15, "phone_number_source_carrier"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x36

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda140;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda140;-><init>()V

    const-string v15, "phone_number_source_ims"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x37

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda141;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda141;-><init>()V

    const-string v15, "port_index"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x38

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda142;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda142;-><init>()V

    const-string v15, "usage_setting"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x39

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda143;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda143;-><init>()V

    const-string v15, "tp_message_ref"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3a

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda144;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda144;-><init>()V

    const-string v15, "user_handle"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3b

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda146;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda146;-><init>()V

    const-string v15, "satellite_enabled"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3c

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda147;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda147;-><init>()V

    const-string v15, "satellite_attach_enabled_for_carrier"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3d

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda148;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda148;-><init>()V

    const-string v15, "is_ntn"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3e

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda149;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda149;-><init>()V

    const-string v15, "service_capabilities"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x3f

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda150;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda150;-><init>()V

    const-string v15, "transfer_status"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x40

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda151;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda151;-><init>()V

    const-string v15, "satellite_entitlement_status"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x41

    aput-object v1, v0, v14

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda152;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda152;-><init>()V

    const-string v15, "satellite_entitlement_plmns"

    invoke-direct {v1, v15, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0x42

    aput-object v1, v0, v14

    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;

    const/16 v0, 0x2c

    .line 304
    new-array v0, v0, [Ljava/util/Map$Entry;

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v14, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda153;

    invoke-direct {v14}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda153;-><init>()V

    invoke-direct {v1, v6, v14}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda154;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda154;-><init>()V

    const-string v14, "name_source"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v3

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda155;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda155;-><init>()V

    const-string v14, "color"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v5

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda157;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda157;-><init>()V

    const-string v14, "data_roaming"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v7

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda158;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda158;-><init>()V

    const-string v14, "is_embedded"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v8

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda159;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda159;-><init>()V

    const-string v14, "is_removable"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v9

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda160;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda160;-><init>()V

    const-string v14, "enable_cmas_extreme_threat_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v10

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda161;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda161;-><init>()V

    const-string v14, "enable_cmas_severe_threat_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v11

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda162;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda162;-><init>()V

    const-string v14, "enable_cmas_amber_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v12

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda163;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda163;-><init>()V

    const-string v14, "enable_emergency_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v13

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda164;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda164;-><init>()V

    const-string v14, "alert_sound_duration"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0xa

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda165;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda165;-><init>()V

    const-string v14, "alert_reminder_interval"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0xb

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda166;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda166;-><init>()V

    const-string v14, "enable_alert_vibrate"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0xc

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda168;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda168;-><init>()V

    const-string v14, "enable_alert_speech"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0xd

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda169;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda169;-><init>()V

    const-string v14, "enable_etws_test_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0xe

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda170;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda170;-><init>()V

    const-string v14, "enable_channel_50_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0xf

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda171;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda171;-><init>()V

    const-string v14, "enable_cmas_test_alerts"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x10

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda172;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda172;-><init>()V

    const-string v14, "show_cmas_opt_out_dialog"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x11

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda173;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda173;-><init>()V

    const-string v14, "volte_vt_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x12

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda174;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda174;-><init>()V

    const-string v14, "vt_ims_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x13

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda175;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda175;-><init>()V

    const-string v14, "wfc_ims_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x14

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda176;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda176;-><init>()V

    const-string v14, "wfc_ims_mode"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x15

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda177;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda177;-><init>()V

    const-string v14, "wfc_ims_roaming_mode"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x16

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda179;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda179;-><init>()V

    const-string v14, "wfc_ims_roaming_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x17

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda180;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda180;-><init>()V

    const-string v14, "is_opportunistic"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x18

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda181;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda181;-><init>()V

    const-string v14, "carrier_id"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x19

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda182;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda182;-><init>()V

    const-string v14, "profile_class"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x1a

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda183;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda183;-><init>()V

    const-string v14, "subscription_type"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x1b

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda184;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda184;-><init>()V

    const-string v14, "uicc_applications_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x1c

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda185;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda185;-><init>()V

    const-string v14, "ims_rcs_uce_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x1d

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda186;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda186;-><init>()V

    const-string v14, "cross_sim_calling_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x1e

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda187;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda187;-><init>()V

    const-string v14, "d2d_sharing_status"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x1f

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda188;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda188;-><init>()V

    const-string v14, "voims_opt_in_status"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x20

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda58;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda58;-><init>()V

    const-string v14, "nr_advanced_calling_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x21

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda59;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda59;-><init>()V

    const-string v14, "port_index"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x22

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda60;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda60;-><init>()V

    const-string v14, "usage_setting"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x23

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda61;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda61;-><init>()V

    const-string v14, "tp_message_ref"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x24

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda62;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda62;-><init>()V

    const-string v14, "user_handle"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x25

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda63;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda63;-><init>()V

    const-string v14, "satellite_enabled"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x26

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda64;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda64;-><init>()V

    const-string v14, "satellite_attach_enabled_for_carrier"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x27

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda65;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda65;-><init>()V

    const-string v14, "is_ntn"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x28

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda66;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda66;-><init>()V

    const-string v14, "service_capabilities"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x29

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda67;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda67;-><init>()V

    const-string v14, "transfer_status"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x2a

    aput-object v1, v0, v6

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda69;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda69;-><init>()V

    const-string v14, "satellite_entitlement_status"

    invoke-direct {v1, v14, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x2b

    aput-object v1, v0, v6

    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;

    const/16 v0, 0x13

    .line 444
    new-array v0, v0, [Ljava/util/Map$Entry;

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v6, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda70;

    invoke-direct {v6}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda70;-><init>()V

    invoke-direct {v1, v4, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda71;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda71;-><init>()V

    const-string v6, "display_name"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v3

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda72;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda72;-><init>()V

    const-string v6, "carrier_name"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v5

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda73;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda73;-><init>()V

    const-string v6, "number"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v7

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda74;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda74;-><init>()V

    const-string v6, "mcc_string"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v8

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda75;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda75;-><init>()V

    const-string v6, "mnc_string"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v9

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda76;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda76;-><init>()V

    const-string v6, "ehplmns"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v10

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda77;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda77;-><init>()V

    const-string v6, "hplmns"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v11

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda78;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda78;-><init>()V

    const-string v6, "card_id"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v12

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda80;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda80;-><init>()V

    const-string v6, "group_uuid"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v13

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda81;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda81;-><init>()V

    const-string v6, "iso_country_code"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0xa

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda82;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda82;-><init>()V

    const-string v6, "group_owner"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0xb

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda83;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda83;-><init>()V

    const-string v6, "enabled_mobile_data_policies"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0xc

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda84;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda84;-><init>()V

    const-string v6, "imsi"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0xd

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda85;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda85;-><init>()V

    const-string v6, "allowed_network_types_for_reasons"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0xe

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda86;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda86;-><init>()V

    const-string v6, "d2d_sharing_contacts"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0xf

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda87;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda87;-><init>()V

    const-string v6, "phone_number_source_carrier"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x10

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda88;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda88;-><init>()V

    const-string v6, "phone_number_source_ims"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x11

    aput-object v1, v0, v4

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda89;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda89;-><init>()V

    const-string v6, "satellite_entitlement_plmns"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x12

    aput-object v1, v0, v4

    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_SET_STRING_METHOD_MAP:Ljava/util/Map;

    .line 509
    new-array v0, v7, [Ljava/util/Map$Entry;

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda91;

    invoke-direct {v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda91;-><init>()V

    const-string v6, "access_rules"

    invoke-direct {v1, v6, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda92;

    invoke-direct {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda92;-><init>()V

    const-string v4, "access_rules_from_carrier_configs"

    invoke-direct {v1, v4, v2}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v3

    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda93;

    invoke-direct {v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda93;-><init>()V

    const-string v3, "rcs_config"

    invoke-direct {v1, v3, v2}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v0, v5

    invoke-static {v0}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_SET_BYTE_ARRAY_METHOD_MAP:Ljava/util/Map;

    .line 528
    const-string v21, "satellite_enabled"

    const-string v22, "satellite_attach_enabled_for_carrier"

    const-string v1, "display_name"

    const-string v2, "name_source"

    const-string v3, "color"

    const-string v4, "data_roaming"

    const-string v5, "volte_vt_enabled"

    const-string v6, "vt_ims_enabled"

    const-string v7, "wfc_ims_enabled"

    const-string v8, "wfc_ims_mode"

    const-string v9, "wfc_ims_roaming_mode"

    const-string v10, "wfc_ims_roaming_enabled"

    const-string v11, "enabled_mobile_data_policies"

    const-string v12, "uicc_applications_enabled"

    const-string v13, "ims_rcs_uce_enabled"

    const-string v14, "cross_sim_calling_enabled"

    const-string v15, "rcs_config"

    const-string v16, "d2d_sharing_status"

    const-string v17, "voims_opt_in_status"

    const-string v18, "d2d_sharing_contacts"

    const-string v19, "nr_advanced_calling_enabled"

    const-string v20, "user_handle"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Set;->of([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->GROUP_SHARING_COLUMNS:Ljava/util/Set;

    .line 557
    const-string v6, "data_enabled_override_rules"

    const-string v7, "allowed_network_types"

    const-string v1, "display_number_format"

    const-string v2, "mcc"

    const-string v3, "mnc"

    const-string v4, "sim_provisioning_status"

    const-string v5, "is_metered"

    invoke-static/range {v1 .. v7}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->DEPRECATED_DATABASE_COLUMNS:Ljava/util/Set;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V
    .registers 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 671
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 587
    new-instance p2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 594
    new-instance p2, Lcom/android/internal/telephony/LocalLog;

    const/16 v0, 0x80

    invoke-direct {p2, v0}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 605
    new-instance p2, Ljava/util/HashMap;

    const/16 v0, 0x10

    invoke-direct {p2, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    const/4 p2, 0x0

    .line 611
    iput-boolean p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mDatabaseInitialized:Z

    .line 672
    const-string p2, "Created SubscriptionDatabaseManager."

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->log(Ljava/lang/String;)V

    .line 673
    iput-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mContext:Landroid/content/Context;

    .line 674
    iput-object p4, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    .line 675
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 676
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x111023d

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAsyncMode:Z

    .line 678
    iput-object p3, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 679
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->initializeDatabase()V

    return-void
.end method

.method private blacklist createDeltaContentValues(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/content/ContentValues;
    .registers 8
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 793
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 795
    invoke-static {}, Landroid/provider/Telephony$SimInfo;->getAllColumns()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 796
    sget-object v3, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->DEPRECATED_DATABASE_COLUMNS:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    goto :goto_d

    .line 798
    :cond_22
    const-string v3, "_id"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_d

    .line 799
    :cond_2b
    invoke-virtual {p0, p2, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_d

    if-eqz p1, :cond_38

    .line 803
    invoke-virtual {p0, p1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_39

    :cond_38
    const/4 v4, 0x0

    .line 807
    :goto_39
    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    .line 808
    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->putObject(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_d

    :cond_43
    return-object v0
.end method

.method private blacklist initializeDatabase()V
    .registers 3

    .line 2237
    iget-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAsyncMode:Z

    if-eqz v0, :cond_d

    .line 2239
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_22

    .line 2248
    :cond_d
    monitor-enter p0

    .line 2249
    :try_start_e
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->loadDatabaseInternal()V

    const/4 v0, 0x1

    .line 2250
    iput-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mDatabaseInitialized:Z

    .line 2251
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    .line 2252
    monitor-exit p0

    :goto_22
    return-void

    :catchall_23
    move-exception v0

    monitor-exit p0
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_23

    throw v0
.end method

.method private blacklist insertNewRecordIntoDatabaseSync(Landroid/content/ContentValues;)I
    .registers 6
    .param p1    # Landroid/content/ContentValues;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 824
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 825
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Telephony$SimInfo;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_52

    .line 826
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_52

    .line 827
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 828
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-eqz v2, :cond_52

    .line 829
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertNewRecordIntoDatabaseSync: contentValues="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logv(Ljava/lang/String;)V

    .line 830
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertNewRecordIntoDatabaseSync: Successfully added subscription. subId="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 831
    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 830
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logl(Ljava/lang/String;)V

    return v1

    .line 836
    :cond_52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "insertNewRecordIntoDatabaseSync: Failed to insert subscription into database. contentValues="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logel(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method private static synthetic blacklist lambda$dump$11(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 3

    .line 2586
    invoke-virtual {p0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return-void
.end method

.method private static synthetic blacklist lambda$getSubscriptionInfoInternalByIccId$10(Ljava/lang/String;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 2

    .line 2496
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getIccId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic blacklist lambda$initializeDatabase$9()V
    .registers 3

    .line 2240
    monitor-enter p0

    .line 2241
    :try_start_1
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->loadDatabaseInternal()V

    const/4 v0, 0x1

    .line 2242
    iput-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mDatabaseInitialized:Z

    .line 2243
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    .line 2244
    monitor-exit p0

    return-void

    :catchall_16
    move-exception v0

    monitor-exit p0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_16

    throw v0
.end method

.method private synthetic blacklist lambda$insertSubscriptionInfo$0(I)V
    .registers 2

    .line 892
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->onSubscriptionChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$loadDatabaseInternal$7(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 2

    .line 2212
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    .line 2213
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result p1

    .line 2212
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->onSubscriptionChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$loadDatabaseInternal$8(Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 4

    .line 2225
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "  "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$removeSubscriptionInfo$1(I)V
    .registers 2

    .line 921
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->onSubscriptionChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$setGroupDisabled$6(I)V
    .registers 2

    .line 2122
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->onSubscriptionChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$updateDatabase$2(ILandroid/content/ContentValues;)V
    .registers 6

    .line 947
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Telephony$SimInfo;->CONTENT_URI:Landroid/net/Uri;

    .line 948
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 947
    invoke-static {v1, v2}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 949
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateDatabase: async updated subscription in the database. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", contentValues= "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 950
    invoke-virtual {p2}, Landroid/content/ContentValues;->getValues()Landroid/util/ArrayMap;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 949
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logv(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$updateSubscription$5(I)V
    .registers 2

    .line 1061
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->onSubscriptionChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$writeDatabaseAndCacheHelper$3(I)V
    .registers 2

    .line 1027
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->onSubscriptionChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$writeDatabaseAndCacheHelper$4(IZLcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;Landroid/content/ContentValues;Ljava/lang/Integer;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 11

    .line 999
    invoke-virtual {p8}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p1, :cond_20

    if-eqz p2, :cond_78

    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_78

    .line 1000
    invoke-virtual {p3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p9}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getGroupUuid()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_78

    .line 1002
    :cond_20
    invoke-virtual {p0, p9, p4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, p5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_78

    .line 1004
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "writeDatabaseAndCacheHelper: subId="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ",columnName="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", newValue="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logv(Ljava/lang/String;)V

    .line 1014
    invoke-virtual {p0, p9}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object p2

    .line 1019
    invoke-interface {p6, p2, p5}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 1022
    invoke-virtual {p7, p4, p5}, Landroid/content/ContentValues;->putObject(Ljava/lang/String;Ljava/lang/Object;)V

    .line 1023
    invoke-virtual {p8}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-direct {p0, p3, p7}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->updateDatabase(ILandroid/content/ContentValues;)I

    move-result p3

    if-lez p3, :cond_78

    .line 1025
    iget-object p3, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p2

    invoke-interface {p3, p8, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1026
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    new-instance p3, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda211;

    invoke-direct {p3, p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda211;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V

    invoke-virtual {p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    :cond_78
    return-void
.end method

.method private blacklist loadDatabaseInternal()V
    .registers 8

    .line 2199
    const-string v0, "loadDatabaseInternal"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logl(Ljava/lang/String;)V

    .line 2200
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/Telephony$SimInfo;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2202
    :try_start_15
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_a1

    .line 2204
    :try_start_1e
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    :cond_24
    :goto_24
    if-eqz v0, :cond_5d

    .line 2207
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 2208
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->createSubscriptionInfoFromCursor(Landroid/database/Cursor;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v3

    .line 2209
    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2210
    iget-object v4, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    .line 2211
    invoke-virtual {v3}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 2210
    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24

    .line 2212
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    new-instance v4, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda41;

    invoke-direct {v4, p0, v3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda41;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    invoke-virtual {v2, v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    const/4 v2, 0x1

    goto :goto_24

    :catchall_5b
    move-exception v1

    goto :goto_a3

    :cond_5d
    if-eqz v2, :cond_92

    .line 2219
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 2220
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 2222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Loaded "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " records from the subscription database."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logl(Ljava/lang/String;)V

    .line 2224
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda42;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V
    :try_end_92
    .catchall {:try_start_1e .. :try_end_92} :catchall_5b

    .line 2228
    :cond_92
    :try_start_92
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_9b
    .catchall {:try_start_92 .. :try_end_9b} :catchall_a1

    if-eqz v0, :cond_a0

    .line 2230
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_a0
    return-void

    :catchall_a1
    move-exception p0

    goto :goto_ad

    .line 2228
    :goto_a3
    :try_start_a3
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2229
    throw v1
    :try_end_ad
    .catchall {:try_start_a3 .. :try_end_ad} :catchall_a1

    :goto_ad
    if-eqz v0, :cond_b7

    .line 2200
    :try_start_af
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_b2
    .catchall {:try_start_af .. :try_end_b2} :catchall_b3

    goto :goto_b7

    :catchall_b3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b7
    :goto_b7
    throw p0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2529
    const-string p0, "SDMGR"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2538
    const-string p0, "SDMGR"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logel(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2556
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->loge(Ljava/lang/String;)V

    .line 2557
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist logl(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2566
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->log(Ljava/lang/String;)V

    .line 2567
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method private blacklist updateDatabase(ILandroid/content/ContentValues;)I
    .registers 5
    .param p2    # Landroid/content/ContentValues;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 934
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateDatabase: prepare to update sub "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logv(Ljava/lang/String;)V

    .line 936
    monitor-enter p0

    .line 937
    :try_start_15
    iget-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mDatabaseInitialized:Z

    if-nez v0, :cond_32

    .line 938
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "updateDatabase: Database has not been initialized. Can\'t update database at this point. contentValues="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logel(Ljava/lang/String;)V

    .line 940
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_30
    move-exception p1

    goto :goto_77

    .line 942
    :cond_32
    monitor-exit p0
    :try_end_33
    .catchall {:try_start_15 .. :try_end_33} :catchall_30

    .line 944
    iget-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAsyncMode:Z

    if-eqz v0, :cond_41

    .line 946
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda212;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda212;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;ILandroid/content/ContentValues;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0

    .line 954
    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateDatabase: sync updated subscription in the database. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", contentValues= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    invoke-virtual {p2}, Landroid/content/ContentValues;->getValues()Landroid/util/ArrayMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 954
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logv(Ljava/lang/String;)V

    .line 957
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Landroid/provider/Telephony$SimInfo;->CONTENT_URI:Landroid/net/Uri;

    .line 958
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 957
    invoke-static {v0, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0

    .line 942
    :goto_77
    :try_start_77
    monitor-exit p0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_30

    throw p1
.end method


# virtual methods
.method protected blacklist createSubscriptionInfoFromCursor(Landroid/database/Cursor;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 5
    .param p1    # Landroid/database/Cursor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2265
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;-><init>()V

    .line 2266
    const-string v1, "_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 2268
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "icc_id"

    .line 2269
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "sim_id"

    .line 2271
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setSimSlotIndex(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "display_name"

    .line 2273
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDisplayName(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "carrier_name"

    .line 2275
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCarrierName(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "name_source"

    .line 2277
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDisplayNameSource(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "color"

    .line 2279
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setIconTint(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "number"

    .line 2281
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setNumber(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "data_roaming"

    .line 2283
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDataRoaming(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "mcc_string"

    .line 2285
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setMcc(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "mnc_string"

    .line 2287
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setMnc(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "ehplmns"

    .line 2289
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setEhplmns(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "hplmns"

    .line 2291
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setHplmns(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "is_embedded"

    .line 2293
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setEmbedded(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2296
    const-string v1, "card_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2298
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCardString(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2300
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/uicc/UiccController;->convertToPublicCardId(Ljava/lang/String;)I

    move-result v1

    .line 2302
    const-string v2, "access_rules"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v2

    if-eqz v2, :cond_10e

    .line 2304
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setNativeAccessRules([B)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2307
    :cond_10e
    const-string v2, "access_rules_from_carrier_configs"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v2

    if-eqz v2, :cond_11d

    .line 2310
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCarrierConfigAccessRules([B)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2313
    :cond_11d
    const-string v2, "rcs_config"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v2

    if-eqz v2, :cond_12c

    .line 2315
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setRcsConfig([B)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2318
    :cond_12c
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCardId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "is_removable"

    .line 2319
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setRemovableEmbedded(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_cmas_extreme_threat_alerts"

    .line 2322
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2321
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastExtremeThreatAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_cmas_severe_threat_alerts"

    .line 2324
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2323
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastSevereThreatAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_cmas_amber_alerts"

    .line 2325
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastAmberAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_emergency_alerts"

    .line 2327
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastEmergencyAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "alert_sound_duration"

    .line 2329
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastAlertSoundDuration(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "alert_reminder_interval"

    .line 2331
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastAlertReminderInterval(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_alert_vibrate"

    .line 2333
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastAlertVibrationEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_alert_speech"

    .line 2335
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastAlertSpeechEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_etws_test_alerts"

    .line 2337
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastEtwsTestAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_channel_50_alerts"

    .line 2339
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastAreaInfoMessageEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enable_cmas_test_alerts"

    .line 2341
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastTestAlertEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "show_cmas_opt_out_dialog"

    .line 2343
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCellBroadcastOptOutDialogEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "volte_vt_enabled"

    .line 2345
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setEnhanced4GModeEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "vt_ims_enabled"

    .line 2347
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setVideoTelephonyEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "wfc_ims_enabled"

    .line 2349
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setWifiCallingEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "wfc_ims_mode"

    .line 2351
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setWifiCallingMode(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "wfc_ims_roaming_mode"

    .line 2353
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setWifiCallingModeForRoaming(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "wfc_ims_roaming_enabled"

    .line 2355
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setWifiCallingEnabledForRoaming(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "is_opportunistic"

    .line 2357
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setOpportunistic(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "group_uuid"

    .line 2359
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setGroupUuid(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "iso_country_code"

    .line 2361
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCountryIso(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "carrier_id"

    .line 2363
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCarrierId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "profile_class"

    .line 2365
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setProfileClass(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "subscription_type"

    .line 2367
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setType(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "group_owner"

    .line 2369
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setGroupOwner(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "enabled_mobile_data_policies"

    .line 2372
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2371
    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setEnabledMobileDataPolicies(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "imsi"

    .line 2374
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setImsi(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "uicc_applications_enabled"

    .line 2376
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setUiccApplicationsEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "ims_rcs_uce_enabled"

    .line 2378
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setRcsUceEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "cross_sim_calling_enabled"

    .line 2380
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCrossSimCallingEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "allowed_network_types_for_reasons"

    .line 2383
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2382
    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setAllowedNetworkTypesForReasons(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "d2d_sharing_status"

    .line 2386
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2385
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDeviceToDeviceStatusSharingPreference(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "voims_opt_in_status"

    .line 2388
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setVoImsOptInEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "d2d_sharing_contacts"

    .line 2391
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2390
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setDeviceToDeviceStatusSharingContacts(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "nr_advanced_calling_enabled"

    .line 2393
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setNrAdvancedCallingEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "phone_number_source_carrier"

    .line 2396
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2395
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setNumberFromCarrier(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "phone_number_source_ims"

    .line 2399
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2398
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setNumberFromIms(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "port_index"

    .line 2401
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setPortIndex(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "usage_setting"

    .line 2403
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setUsageSetting(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "tp_message_ref"

    .line 2405
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setLastUsedTPMessageReference(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "user_handle"

    .line 2407
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setUserId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "satellite_enabled"

    .line 2409
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setSatelliteEnabled(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "satellite_attach_enabled_for_carrier"

    .line 2412
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2411
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setSatelliteAttachEnabledForCarrier(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "service_capabilities"

    .line 2415
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2414
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setServiceCapabilities(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "satellite_entitlement_status"

    .line 2418
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2417
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setSatelliteEntitlementStatus(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v1

    const-string v2, "satellite_entitlement_plmns"

    .line 2421
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2420
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setSatelliteEntitlementPlmns(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2423
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v1

    if-eqz v1, :cond_3fa

    .line 2424
    const-string v1, "is_ntn"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setOnlyNonTerrestrialNetwork(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2427
    :cond_3fa
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportPsimToEsimConversion()Z

    move-result p0

    if-eqz p0, :cond_40f

    .line 2428
    const-string p0, "transfer_status"

    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    invoke-interface {p1, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setTransferStatus(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    .line 2431
    :cond_40f
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    return-object p0
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7
    .param p1    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2579
    new-instance v0, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 2580
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2581
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2582
    const-string v1, "All subscriptions:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2583
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2584
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2586
    :try_start_35
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    new-instance v2, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda190;

    invoke-direct {v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda190;-><init>(Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V
    :try_end_3f
    .catchall {:try_start_35 .. :try_end_3f} :catchall_ac

    .line 2588
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2590
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2591
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 2592
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mAsyncMode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAsyncMode:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2593
    monitor-enter p0

    .line 2594
    :try_start_65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDatabaseInitialized="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mDatabaseInitialized:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2595
    monitor-exit p0
    :try_end_7c
    .catchall {:try_start_65 .. :try_end_7c} :catchall_a9

    .line 2596
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mReadWriteLock="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2597
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->println()V

    .line 2598
    const-string v1, "Local log:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2599
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2600
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2601
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    .line 2602
    invoke-virtual {v0}, Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/AndroidUtilIndentingPrintWriter;

    return-void

    :catchall_a9
    move-exception p1

    .line 2595
    :try_start_aa
    monitor-exit p0
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_a9

    throw p1

    :catchall_ac
    move-exception p1

    .line 2588
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2589
    throw p1
.end method

.method public blacklist getAllSubscriptions()Ljava/util/List;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;",
            ">;"
        }
    .end annotation

    .line 2477
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2479
    :try_start_9
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_1e

    .line 2481
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_1e
    move-exception v0

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2482
    throw v0
.end method

.method protected blacklist getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 700
    sget-object p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_GET_METHOD_MAP:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 701
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/function/Function;

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 703
    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid column name "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2464
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2466
    :try_start_9
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_1f

    .line 2468
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_1f
    move-exception p1

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2469
    throw p1
.end method

.method public blacklist getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2493
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2495
    :try_start_9
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda20;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda20;-><init>(Ljava/lang/String;)V

    .line 2496
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2497
    invoke-interface {p1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    .line 2498
    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_31

    .line 2500
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1

    :catchall_31
    move-exception p1

    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2501
    throw p1
.end method

.method public blacklist getSubscriptionProperty(ILjava/lang/String;)Ljava/lang/Object;
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 720
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 726
    invoke-virtual {p0, v0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoFieldByColumnName(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 722
    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSubscriptionProperty: Invalid subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", columnName="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist insertSubscriptionInfo(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)I
    .registers 5
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 852
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 854
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-nez v0, :cond_7d

    .line 859
    monitor-enter p0

    .line 860
    :try_start_e
    iget-boolean v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mDatabaseInitialized:Z

    if-eqz v0, :cond_73

    .line 865
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_71

    .line 869
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v0, 0x0

    .line 874
    :try_start_1d
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->createDeltaContentValues(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/content/ContentValues;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->insertNewRecordIntoDatabaseSync(Landroid/content/ContentValues;)I

    move-result v0

    if-lez v0, :cond_3f

    .line 880
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 881
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object p1

    .line 882
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p1

    .line 880
    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    :catchall_3d
    move-exception p1

    goto :goto_67

    .line 885
    :cond_3f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertSubscriptionInfo: Failed to insert a new subscription. subInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logel(Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_1d .. :try_end_53} :catchall_3d

    .line 889
    :goto_53
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 892
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda17;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return v0

    .line 889
    :goto_67
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 890
    throw p1

    :catchall_71
    move-exception p1

    goto :goto_7b

    .line 861
    :cond_73
    :try_start_73
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Database has not been initialized. Can\'t insert new record at this point."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 865
    :goto_7b
    monitor-exit p0
    :try_end_7c
    .catchall {:try_start_73 .. :try_end_7c} :catchall_71

    throw p1

    .line 855
    :cond_7d
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "insertSubscriptionInfo: Not a new subscription to insert. subInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected blacklist onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;
    .registers 2

    .line 2608
    new-instance p0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V

    return-object p0
.end method

.method public blacklist reloadDatabaseSync()V
    .registers 2

    .line 2190
    const-string v0, "reloadDatabaseSync"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logl(Ljava/lang/String;)V

    .line 2192
    invoke-direct {p0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->loadDatabaseInternal()V

    return-void
.end method

.method public blacklist removeSubscriptionInfo(I)V
    .registers 6

    .line 904
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 908
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 910
    :try_start_15
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Telephony$SimInfo;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "_id=?"

    .line 912
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 910
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_39

    .line 913
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4d

    :catchall_37
    move-exception p1

    goto :goto_61

    .line 915
    :cond_39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to remove subscription with subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logel(Ljava/lang/String;)V
    :try_end_4d
    .catchall {:try_start_15 .. :try_end_4d} :catchall_37

    .line 918
    :goto_4d
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 921
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda207;

    invoke-direct {v1, p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda207;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    return-void

    .line 918
    :goto_61
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 919
    throw p1

    .line 905
    :cond_6b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is invalid."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setAllowedNetworkTypesForReasons(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1891
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1892
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "allowed_network_types_for_reasons"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCardId(II)V
    .registers 5

    .line 1326
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1328
    :try_start_9
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    if-eqz v0, :cond_38

    .line 1337
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1338
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v0

    .line 1339
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setCardId(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p2

    .line 1337
    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_9 .. :try_end_2c} :catchall_36

    .line 1342
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_36
    move-exception p1

    goto :goto_4f

    .line 1330
    :cond_38
    :try_start_38
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCardId: Subscription doesn\'t exist. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_4f
    .catchall {:try_start_38 .. :try_end_4f} :catchall_36

    .line 1342
    :goto_4f
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 1343
    throw p1
.end method

.method public blacklist setCardString(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1305
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1307
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/uicc/UiccController;->convertToPublicCardId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setCardId(II)V

    .line 1308
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "card_id"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCarrierConfigAccessRules(I[B)V
    .registers 5
    .param p2    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1371
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1372
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda194;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda194;-><init>()V

    const-string v1, "access_rules_from_carrier_configs"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCarrierConfigAccessRules(I[Landroid/telephony/UiccAccessRule;)V
    .registers 5
    .param p2    # [Landroid/telephony/UiccAccessRule;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1388
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1389
    invoke-static {p2}, Landroid/telephony/UiccAccessRule;->encodeRules([Landroid/telephony/UiccAccessRule;)[B

    move-result-object p2

    .line 1390
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda194;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda194;-><init>()V

    const-string v1, "access_rules_from_carrier_configs"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCarrierId(II)V
    .registers 5

    .line 1735
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "carrier_id"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCarrierName(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1121
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1122
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda199;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda199;-><init>()V

    const-string v1, "carrier_name"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastAlertReminderInterval(II)V
    .registers 5

    .line 1496
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda21;-><init>()V

    .line 1495
    const-string v1, "alert_reminder_interval"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastAlertSoundDuration(II)V
    .registers 5

    .line 1482
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda14;-><init>()V

    .line 1481
    const-string v1, "alert_sound_duration"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastAlertSpeechEnabled(II)V
    .registers 5

    .line 1524
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda195;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda195;-><init>()V

    const-string v1, "enable_alert_speech"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastAlertVibrationEnabled(II)V
    .registers 5

    .line 1510
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda197;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda197;-><init>()V

    const-string v1, "enable_alert_vibrate"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastAmberAlertEnabled(II)V
    .registers 5

    .line 1452
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "enable_cmas_amber_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastAreaInfoMessageEnabled(II)V
    .registers 5

    .line 1554
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda34;-><init>()V

    .line 1553
    const-string v1, "enable_channel_50_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastEmergencyAlertEnabled(II)V
    .registers 5

    .line 1468
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda32;-><init>()V

    .line 1467
    const-string v1, "enable_emergency_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastEtwsTestAlertEnabled(II)V
    .registers 5

    .line 1539
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda54;-><init>()V

    .line 1538
    const-string v1, "enable_etws_test_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastExtremeThreatAlertEnabled(II)V
    .registers 5

    .line 1422
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda1;-><init>()V

    .line 1421
    const-string v1, "enable_cmas_extreme_threat_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastOptOutDialogEnabled(II)V
    .registers 5

    .line 1580
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "show_cmas_opt_out_dialog"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastSevereThreatAlertEnabled(II)V
    .registers 5

    .line 1438
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda16;-><init>()V

    .line 1437
    const-string v1, "enable_cmas_severe_threat_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCellBroadcastTestAlertEnabled(II)V
    .registers 5

    .line 1567
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "enable_cmas_test_alerts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCountryIso(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1719
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1720
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "iso_country_code"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setCrossSimCallingEnabled(II)V
    .registers 5

    .line 1861
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda48;-><init>()V

    .line 1860
    const-string v1, "cross_sim_calling_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setDataRoaming(II)V
    .registers 5

    .line 1179
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda198;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda198;-><init>()V

    const-string v1, "data_roaming"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setDeviceToDeviceStatusSharingContacts(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1936
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1937
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "d2d_sharing_contacts"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setDeviceToDeviceStatusSharingPreference(II)V
    .registers 5

    .line 1908
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda8;-><init>()V

    .line 1907
    const-string v1, "d2d_sharing_status"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setDisplayName(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1106
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1107
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "display_name"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setDisplayNameSource(II)V
    .registers 5

    .line 1137
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "name_source"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setEhplmns(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1235
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1236
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda193;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda193;-><init>()V

    const-string v1, "ehplmns"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setEhplmns(I[Ljava/lang/String;)V
    .registers 4
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1220
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1221
    invoke-static {p2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda13;-><init>()V

    .line 1222
    invoke-static {v0}, Ljava/util/function/Predicate;->not(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    const-string v0, ","

    .line 1223
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 1221
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setEhplmns(ILjava/lang/String;)V

    return-void
.end method

.method public blacklist setEmbedded(II)V
    .registers 5

    .line 1278
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "is_embedded"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setEmbedded(IZ)V
    .registers 3

    .line 1291
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setEmbedded(II)V

    return-void
.end method

.method public blacklist setEnabledMobileDataPolicies(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1790
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1791
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "enabled_mobile_data_policies"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setEnhanced4GModeEnabled(II)V
    .registers 5

    .line 1594
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda27;-><init>()V

    .line 1593
    const-string v1, "volte_vt_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setGroupDisabled(IZ)V
    .registers 7

    .line 2100
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2102
    :try_start_9
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    if-eqz v0, :cond_52

    .line 2107
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isGroupDisabled()Z

    move-result v1

    if-eq v1, p2, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    .line 2112
    :goto_20
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 2113
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->onCreateSubscriptionInfoInternalBuilder(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object v0

    .line 2114
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->setGroupDisabled(Z)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;->build()Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p2

    .line 2112
    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_9 .. :try_end_35} :catchall_50

    .line 2117
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    if-eqz v1, :cond_4f

    .line 2121
    const-string p2, "setGroupDisabled value changed, firing the callback"

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->log(Ljava/lang/String;)V

    .line 2122
    iget-object p2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda52;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda52;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    :cond_4f
    return-void

    :catchall_50
    move-exception p1

    goto :goto_69

    .line 2104
    :cond_52
    :try_start_52
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGroupDisabled: Subscription doesn\'t exist. subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_69
    .catchall {:try_start_52 .. :try_end_69} :catchall_50

    .line 2117
    :goto_69
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 2118
    throw p1
.end method

.method public blacklist setGroupOwner(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1776
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1777
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda203;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda203;-><init>()V

    const-string v1, "group_owner"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setGroupUuid(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1705
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1706
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "group_uuid"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setHplmns(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1264
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1265
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "hplmns"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setHplmns(I[Ljava/lang/String;)V
    .registers 4
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1249
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1250
    invoke-static {p2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda13;-><init>()V

    .line 1251
    invoke-static {v0}, Ljava/util/function/Predicate;->not(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    const-string v0, ","

    .line 1252
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 1250
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setHplmns(ILjava/lang/String;)V

    return-void
.end method

.method public blacklist setIccId(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1077
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1078
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda209;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda209;-><init>()V

    const-string v1, "icc_id"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setIconTint(II)V
    .registers 5

    .line 1150
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "color"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setImsi(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1805
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1806
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda206;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda206;-><init>()V

    const-string v1, "imsi"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setLastUsedTPMessageReference(II)V
    .registers 5

    .line 2020
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda46;-><init>()V

    .line 2019
    const-string v1, "tp_message_ref"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setMcc(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1192
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1193
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "mcc_string"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setMnc(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1206
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1207
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda208;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda208;-><init>()V

    const-string v1, "mnc_string"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setNativeAccessRules(I[B)V
    .registers 5
    .param p2    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1356
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1357
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda205;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda205;-><init>()V

    const-string v1, "access_rules"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setNrAdvancedCallingEnabled(II)V
    .registers 5

    .line 1952
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda6;-><init>()V

    .line 1951
    const-string v1, "nr_advanced_calling_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setNtn(II)V
    .registers 5

    .line 2078
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 2081
    :cond_9
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "is_ntn"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setNumber(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1163
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1164
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "number"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setNumberFromCarrier(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1965
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1966
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda191;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda191;-><init>()V

    const-string v1, "phone_number_source_carrier"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setNumberFromIms(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1979
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1980
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "phone_number_source_ims"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setOpportunistic(II)V
    .registers 5

    .line 1690
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "is_opportunistic"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setOpportunistic(IZ)V
    .registers 3

    .line 1678
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setOpportunistic(II)V

    return-void
.end method

.method public blacklist setPortIndex(II)V
    .registers 5

    .line 1993
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda210;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda210;-><init>()V

    const-string v1, "port_index"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setProfileClass(II)V
    .registers 5

    .line 1750
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda202;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda202;-><init>()V

    const-string v1, "profile_class"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setRcsConfig(I[B)V
    .registers 5
    .param p2    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1874
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1875
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda204;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda204;-><init>()V

    const-string v1, "rcs_config"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setRcsUceEnabled(II)V
    .registers 5

    .line 1846
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "ims_rcs_uce_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setRemovableEmbedded(II)V
    .registers 5

    .line 1406
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda192;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda192;-><init>()V

    const-string v1, "is_removable"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setSatelliteAttachEnabledForCarrier(II)V
    .registers 5

    .line 2064
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda201;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda201;-><init>()V

    .line 2062
    const-string v1, "satellite_attach_enabled_for_carrier"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setSatelliteEnabled(II)V
    .registers 5

    .line 2047
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda18;-><init>()V

    .line 2046
    const-string v1, "satellite_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setSatelliteEntitlementPlmnList(ILjava/util/List;)V
    .registers 4
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2179
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    const-string v0, ","

    .line 2180
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    .line 2179
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 2181
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSatelliteEntitlementPlmns(ILjava/lang/String;)V

    return-void
.end method

.method public blacklist setSatelliteEntitlementPlmns(ILjava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2164
    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "satellite_entitlement_plmns"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setSatelliteEntitlementStatus(II)V
    .registers 5

    .line 2151
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda5;-><init>()V

    .line 2149
    const-string v1, "satellite_entitlement_status"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setServiceCapabilities(II)V
    .registers 5

    .line 2132
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->dataOnlyCellularService()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 2136
    :cond_9
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda56;-><init>()V

    .line 2135
    const-string v1, "service_capabilities"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setSimSlotIndex(II)V
    .registers 5

    .line 1092
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "sim_id"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setSubscriptionProperty(ILjava/lang/String;Ljava/lang/Object;)V
    .registers 8
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 745
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_SET_INTEGER_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ", cannot cast "

    const-string v3, "columnName="

    if-eqz v1, :cond_57

    .line 749
    instance-of v1, p3, Ljava/lang/String;

    if-eqz v1, :cond_17

    .line 750
    check-cast p3, Ljava/lang/String;

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    goto :goto_21

    .line 751
    :cond_17
    instance-of v1, p3, Ljava/lang/Integer;

    if-eqz v1, :cond_33

    .line 752
    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    .line 757
    :goto_21
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/util/function/TriConsumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p0, p1, p3}, Lcom/android/internal/util/function/TriConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_96

    .line 754
    :cond_33
    new-instance p0, Ljava/lang/ClassCastException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 755
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " to integer."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 758
    :cond_57
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_SET_STRING_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 760
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/util/function/TriConsumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p3, Ljava/lang/String;

    invoke-interface {p2, p0, p1, p3}, Lcom/android/internal/util/function/TriConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_96

    .line 761
    :cond_6f
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->SUBSCRIPTION_SET_BYTE_ARRAY_METHOD_MAP:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bb

    .line 765
    instance-of v1, p3, Ljava/lang/String;

    if-eqz v1, :cond_83

    .line 766
    check-cast p3, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p3, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p3

    goto :goto_89

    .line 767
    :cond_83
    instance-of v1, p3, [B

    if-eqz v1, :cond_97

    .line 768
    check-cast p3, [B

    .line 773
    :goto_89
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/internal/util/function/TriConsumer;

    .line 774
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 773
    invoke-interface {p2, p0, p1, p3}, Lcom/android/internal/util/function/TriConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_96
    return-void

    .line 770
    :cond_97
    new-instance p0, Ljava/lang/ClassCastException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 771
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " to byte[]."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 776
    :cond_bb
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Does not support set "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist setSubscriptionType(II)V
    .registers 5

    .line 1763
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "subscription_type"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setTransferStatus(II)V
    .registers 5

    .line 2513
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->supportPsimToEsimConversion()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2514
    const-string p1, "SubscriptionDatabaseManager:supportPsimToEsimConversion is false"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->log(Ljava/lang/String;)V

    return-void

    .line 2519
    :cond_e
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda39;-><init>()V

    .line 2518
    const-string v1, "transfer_status"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setUiccApplicationsEnabled(II)V
    .registers 5

    .line 1832
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda19;-><init>()V

    .line 1831
    const-string v1, "uicc_applications_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setUiccApplicationsEnabled(IZ)V
    .registers 3

    .line 1819
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setUiccApplicationsEnabled(II)V

    return-void
.end method

.method public blacklist setUsageSetting(II)V
    .registers 5

    .line 2006
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "usage_setting"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setUserId(II)V
    .registers 5

    .line 2033
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "user_handle"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setVideoTelephonyEnabled(II)V
    .registers 5

    .line 1607
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "vt_ims_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setVoImsOptInEnabled(II)V
    .registers 5

    .line 1921
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "voims_opt_in_status"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setWifiCallingEnabled(II)V
    .registers 5

    .line 1621
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "wfc_ims_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setWifiCallingEnabledForRoaming(II)V
    .registers 5

    .line 1665
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda24;-><init>()V

    .line 1664
    const-string v1, "wfc_ims_roaming_enabled"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setWifiCallingMode(II)V
    .registers 5

    .line 1635
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda196;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda196;-><init>()V

    const-string v1, "wfc_ims_mode"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist setWifiCallingModeForRoaming(II)V
    .registers 5

    .line 1650
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda200;

    invoke-direct {v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda200;-><init>()V

    .line 1649
    const-string v1, "wfc_ims_roaming_mode"

    invoke-virtual {p0, p1, v1, p2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method public blacklist syncToGroup(I)V
    .registers 5

    .line 2444
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 2448
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->GROUP_SHARING_COLUMNS:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2451
    invoke-virtual {p0, p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionProperty(ILjava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, p1, v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/Object;)V

    goto :goto_12

    :cond_26
    return-void

    .line 2445
    :cond_27
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public blacklist updateSubscription(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1045
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1048
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1050
    :try_start_c
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v0

    .line 1051
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    .line 1052
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSubscriptionId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1051
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    if-eqz v1, :cond_5c

    .line 1057
    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->equalsDbItemsOnly(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z

    move-result v2
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_50

    if-eqz v2, :cond_32

    .line 1064
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 1059
    :cond_32
    :try_start_32
    invoke-direct {p0, v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->createDeltaContentValues(Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Landroid/content/ContentValues;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->updateDatabase(ILandroid/content/ContentValues;)I

    move-result v1

    if-lez v1, :cond_52

    .line 1060
    iget-object v1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1061
    iget-object p1, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mCallback:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, v0}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;I)V

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V
    :try_end_4f
    .catchall {:try_start_32 .. :try_end_4f} :catchall_50

    goto :goto_52

    :catchall_50
    move-exception p1

    goto :goto_73

    .line 1064
    :cond_52
    :goto_52
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 1054
    :cond_5c
    :try_start_5c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSubscription: subscription does not exist. subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_73
    .catchall {:try_start_5c .. :try_end_73} :catchall_50

    .line 1064
    :goto_73
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 1065
    throw p1
.end method

.method protected blacklist writeDatabaseAndCacheHelper(ILjava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;)V
    .registers 16
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            "TT;",
            "Ljava/util/function/BiFunction<",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;",
            "TT;",
            "Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal$Builder;",
            ">;)V"
        }
    .end annotation

    .line 981
    const-string v0, ", columnName="

    const-string v1, "Subscription doesn\'t exist. subId="

    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    .line 984
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 986
    :try_start_12
    iget-object v2, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    .line 987
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    if-eqz v6, :cond_43

    .line 996
    sget-object v0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->GROUP_SHARING_COLUMNS:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 998
    iget-object v0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mAllSubscriptionInfoInternalCache:Ljava/util/Map;

    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda29;

    move-object v2, v1

    move-object v3, p0

    move v4, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v2 .. v10}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$$ExternalSyntheticLambda29;-><init>(Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;IZLcom/android/internal/telephony/subscription/SubscriptionInfoInternal;Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/BiFunction;Landroid/content/ContentValues;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V
    :try_end_37
    .catchall {:try_start_12 .. :try_end_37} :catchall_41

    .line 1033
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_41
    move-exception p1

    goto :goto_76

    .line 989
    :cond_43
    :try_start_43
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->logel(Ljava/lang/String;)V

    .line 990
    new-instance p3, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_76
    .catchall {:try_start_43 .. :try_end_76} :catchall_41

    .line 1033
    :goto_76
    iget-object p0, p0, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {p0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 1034
    throw p1
.end method
