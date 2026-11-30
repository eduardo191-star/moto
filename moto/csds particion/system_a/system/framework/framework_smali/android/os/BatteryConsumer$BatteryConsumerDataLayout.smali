.class Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;
.super Ljava/lang/Object;
.source "BatteryConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/BatteryConsumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BatteryConsumerDataLayout"
.end annotation


# static fields
.field private static final blacklist KEY_ARRAY:[Landroid/os/BatteryConsumer$Key;

.field public static final blacklist POWER_MODEL_NOT_INCLUDED:I = -0x1


# instance fields
.field public final blacklist columnCount:I

.field public final blacklist customPowerComponentCount:I

.field public final blacklist customPowerComponentNames:[Ljava/lang/String;

.field public final blacklist firstCustomConsumedPowerColumn:I

.field public final blacklist firstCustomUsageDurationColumn:I

.field public final blacklist keys:[[Landroid/os/BatteryConsumer$Key;

.field public final blacklist powerModelsIncluded:Z

.field public final blacklist processStateDataIncluded:Z

.field public final blacklist processStateKeys:[[Landroid/os/BatteryConsumer$Key;

.field public final blacklist totalConsumedPowerColumnIndex:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 690
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/os/BatteryConsumer$Key;

    sput-object v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->KEY_ARRAY:[Landroid/os/BatteryConsumer$Key;

    return-void
.end method

.method private constructor blacklist <init>(I[Ljava/lang/String;ZZ)V
    .registers 25
    .param p1, "firstColumn"    # I
    .param p2, "customPowerComponentNames"    # [Ljava/lang/String;
    .param p3, "powerModelsIncluded"    # Z
    .param p4, "includeProcessStateData"    # Z

    .line 704
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 705
    iput-object v1, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentNames:[Ljava/lang/String;

    .line 706
    array-length v4, v1

    iput v4, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    .line 707
    iput-boolean v2, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->powerModelsIncluded:Z

    .line 708
    iput-boolean v3, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->processStateDataIncluded:Z

    .line 710
    move/from16 v4, p1

    .line 712
    .local v4, "columnIndex":I
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "columnIndex":I
    .local v5, "columnIndex":I
    iput v4, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->totalConsumedPowerColumnIndex:I

    .line 714
    const/16 v4, 0x12

    new-array v6, v4, [[Landroid/os/BatteryConsumer$Key;

    iput-object v6, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    .line 716
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 717
    .local v6, "perComponentKeys":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/BatteryConsumer$Key;>;"
    const/4 v7, 0x0

    move v14, v7

    .local v14, "componentId":I
    :goto_27
    const/4 v15, 0x5

    if-ge v14, v4, :cond_a6

    .line 718
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 721
    new-instance v13, Landroid/os/BatteryConsumer$Key;

    .line 723
    const/16 v16, -0x1

    if-eqz v2, :cond_38

    .line 724
    add-int/lit8 v7, v5, 0x1

    move v10, v5

    move v11, v7

    .end local v5    # "columnIndex":I
    .local v7, "columnIndex":I
    goto :goto_3b

    .line 725
    .end local v7    # "columnIndex":I
    .restart local v5    # "columnIndex":I
    :cond_38
    move v11, v5

    move/from16 v10, v16

    .end local v5    # "columnIndex":I
    .local v11, "columnIndex":I
    :goto_3b
    add-int/lit8 v12, v11, 0x1

    .end local v11    # "columnIndex":I
    .local v12, "columnIndex":I
    add-int/lit8 v5, v12, 0x1

    .end local v12    # "columnIndex":I
    .restart local v5    # "columnIndex":I
    const/16 v17, 0x0

    const/4 v9, 0x0

    move-object v7, v13

    move v8, v14

    move-object v4, v13

    move-object/from16 v13, v17

    invoke-direct/range {v7 .. v13}, Landroid/os/BatteryConsumer$Key;-><init>(IIIIILandroid/os/BatteryConsumer$Key-IA;)V

    .line 721
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 731
    if-eqz v3, :cond_95

    .line 732
    const/4 v4, 0x0

    .line 733
    .local v4, "isSupported":Z
    invoke-static {}, Landroid/os/BatteryConsumer;->-$$Nest$sfgetSUPPORTED_POWER_COMPONENTS_PER_PROCESS_STATE()[I

    move-result-object v7

    array-length v8, v7

    const/4 v9, 0x0

    :goto_56
    if-ge v9, v8, :cond_61

    aget v10, v7, v9

    .line 734
    .local v10, "id":I
    if-ne v10, v14, :cond_5e

    .line 735
    const/4 v4, 0x1

    .line 736
    goto :goto_61

    .line 733
    .end local v10    # "id":I
    :cond_5e
    add-int/lit8 v9, v9, 0x1

    goto :goto_56

    .line 739
    :cond_61
    :goto_61
    if-eqz v4, :cond_95

    .line 740
    const/4 v7, 0x0

    move v13, v7

    .local v13, "processState":I
    :goto_65
    if-ge v13, v15, :cond_93

    .line 742
    if-nez v13, :cond_6c

    .line 743
    move/from16 v19, v13

    goto :goto_8f

    .line 746
    :cond_6c
    new-instance v12, Landroid/os/BatteryConsumer$Key;

    .line 748
    if-eqz v2, :cond_75

    .line 749
    add-int/lit8 v7, v5, 0x1

    move v10, v5

    move v11, v7

    .end local v5    # "columnIndex":I
    .restart local v7    # "columnIndex":I
    goto :goto_78

    .line 750
    .end local v7    # "columnIndex":I
    .restart local v5    # "columnIndex":I
    :cond_75
    move v11, v5

    move/from16 v10, v16

    .end local v5    # "columnIndex":I
    .restart local v11    # "columnIndex":I
    :goto_78
    add-int/lit8 v5, v11, 0x1

    .end local v11    # "columnIndex":I
    .restart local v5    # "columnIndex":I
    add-int/lit8 v17, v5, 0x1

    .end local v5    # "columnIndex":I
    .local v17, "columnIndex":I
    const/16 v18, 0x0

    move-object v7, v12

    move v8, v14

    move v9, v13

    move-object v15, v12

    move v12, v5

    move/from16 v19, v13

    .end local v13    # "processState":I
    .local v19, "processState":I
    move-object/from16 v13, v18

    invoke-direct/range {v7 .. v13}, Landroid/os/BatteryConsumer$Key;-><init>(IIIIILandroid/os/BatteryConsumer$Key-IA;)V

    .line 746
    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v5, v17

    .line 741
    .end local v17    # "columnIndex":I
    .restart local v5    # "columnIndex":I
    :goto_8f
    add-int/lit8 v13, v19, 0x1

    const/4 v15, 0x5

    .end local v19    # "processState":I
    .restart local v13    # "processState":I
    goto :goto_65

    .line 740
    :cond_93
    move/from16 v19, v13

    .line 758
    .end local v4    # "isSupported":Z
    .end local v13    # "processState":I
    :cond_95
    iget-object v4, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    sget-object v7, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->KEY_ARRAY:[Landroid/os/BatteryConsumer$Key;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/os/BatteryConsumer$Key;

    aput-object v7, v4, v14

    .line 717
    add-int/lit8 v14, v14, 0x1

    const/16 v4, 0x12

    goto :goto_27

    .line 761
    .end local v14    # "componentId":I
    :cond_a6
    if-eqz v3, :cond_f2

    .line 762
    const/4 v4, 0x5

    new-array v7, v4, [[Landroid/os/BatteryConsumer$Key;

    iput-object v7, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->processStateKeys:[[Landroid/os/BatteryConsumer$Key;

    .line 763
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 764
    .local v7, "perProcStateKeys":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/BatteryConsumer$Key;>;"
    const/4 v8, 0x0

    .local v8, "processState":I
    :goto_b3
    if-ge v8, v4, :cond_f1

    .line 765
    if-nez v8, :cond_b8

    .line 766
    goto :goto_ee

    .line 769
    :cond_b8
    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    .line 770
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_bc
    iget-object v10, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    array-length v10, v10

    if-ge v9, v10, :cond_e2

    .line 771
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_c2
    iget-object v11, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    aget-object v11, v11, v9

    array-length v11, v11

    if-ge v10, v11, :cond_df

    .line 772
    iget-object v11, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    aget-object v11, v11, v9

    aget-object v11, v11, v10

    iget v11, v11, Landroid/os/BatteryConsumer$Key;->processState:I

    if-ne v11, v8, :cond_dc

    .line 773
    iget-object v11, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->keys:[[Landroid/os/BatteryConsumer$Key;

    aget-object v11, v11, v9

    aget-object v11, v11, v10

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 771
    :cond_dc
    add-int/lit8 v10, v10, 0x1

    goto :goto_c2

    .line 770
    .end local v10    # "j":I
    :cond_df
    add-int/lit8 v9, v9, 0x1

    goto :goto_bc

    .line 777
    .end local v9    # "i":I
    :cond_e2
    iget-object v9, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->processStateKeys:[[Landroid/os/BatteryConsumer$Key;

    sget-object v10, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->KEY_ARRAY:[Landroid/os/BatteryConsumer$Key;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Landroid/os/BatteryConsumer$Key;

    aput-object v10, v9, v8

    .line 764
    :goto_ee
    add-int/lit8 v8, v8, 0x1

    goto :goto_b3

    .line 779
    .end local v7    # "perProcStateKeys":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/BatteryConsumer$Key;>;"
    .end local v8    # "processState":I
    :cond_f1
    goto :goto_f5

    .line 780
    :cond_f2
    const/4 v4, 0x0

    iput-object v4, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->processStateKeys:[[Landroid/os/BatteryConsumer$Key;

    .line 783
    :goto_f5
    iput v5, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->firstCustomConsumedPowerColumn:I

    .line 784
    iget v4, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    add-int/2addr v5, v4

    .line 786
    iput v5, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->firstCustomUsageDurationColumn:I

    .line 787
    iget v4, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->customPowerComponentCount:I

    add-int/2addr v5, v4

    .line 789
    iput v5, v0, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;->columnCount:I

    .line 790
    return-void
.end method

.method synthetic constructor blacklist <init>(I[Ljava/lang/String;ZZLandroid/os/BatteryConsumer$BatteryConsumerDataLayout-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/os/BatteryConsumer$BatteryConsumerDataLayout;-><init>(I[Ljava/lang/String;ZZ)V

    return-void
.end method
