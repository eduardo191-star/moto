.class public abstract Lcom/android/server/wifi/util/FeatureBitsetUtils;
.super Ljava/lang/Object;
.source "FeatureBitsetUtils.java"


# static fields
.field protected static final ALL_FEATURES:Landroid/util/SparseArray;

.field protected static final NEWEST_FEATURE_INDEX:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 30
    new-instance v0, Lcom/android/server/wifi/util/FeatureBitsetUtils$1;

    invoke-direct {v0}, Lcom/android/server/wifi/util/FeatureBitsetUtils$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/util/FeatureBitsetUtils;->ALL_FEATURES:Landroid/util/SparseArray;

    const/4 v0, 0x0

    move v1, v0

    .line 109
    :goto_9
    sget-object v2, Lcom/android/server/wifi/util/FeatureBitsetUtils;->ALL_FEATURES:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v0, v3, :cond_1c

    .line 110
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 112
    :cond_1c
    sput v1, Lcom/android/server/wifi/util/FeatureBitsetUtils;->NEWEST_FEATURE_INDEX:I

    return-void
.end method

.method public static formatSupportedFeatures(Ljava/util/BitSet;)Ljava/lang/String;
    .registers 5

    if-eqz p0, :cond_57

    .line 119
    invoke-virtual {p0}, Ljava/util/BitSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_57

    .line 120
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 121
    :goto_11
    sget-object v2, Lcom/android/server/wifi/util/FeatureBitsetUtils;->ALL_FEATURES:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_34

    .line 122
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 123
    invoke-virtual {p0, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 124
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 125
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 132
    :cond_34
    invoke-virtual {p0}, Ljava/util/BitSet;->length()I

    move-result p0

    sget v1, Lcom/android/server/wifi/util/FeatureBitsetUtils;->NEWEST_FEATURE_INDEX:I

    add-int/lit8 v1, v1, 0x1

    if-le p0, v1, :cond_44

    .line 133
    const-string p0, "+ UNRECOGNIZED FEATURE(S)"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4d

    .line 136
    :cond_44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 138
    :goto_4d
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 119
    :cond_57
    :goto_57
    const-string p0, "[]"

    return-object p0
.end method
