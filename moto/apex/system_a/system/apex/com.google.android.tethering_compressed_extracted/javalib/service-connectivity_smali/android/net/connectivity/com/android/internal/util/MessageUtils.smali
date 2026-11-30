.class public abstract Landroid/net/connectivity/com/android/internal/util/MessageUtils;
.super Ljava/lang/Object;
.source "MessageUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/internal/util/MessageUtils$DuplicateConstantError;
    }
.end annotation


# static fields
.field public static final DEFAULT_PREFIXES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "MessageUtils"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 120
    const-string v0, "CMD_"

    const-string v1, "EVENT_"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->DEFAULT_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method public static findMessageNames([Ljava/lang/Class;)Landroid/util/SparseArray;
    .registers 2

    .line 130
    sget-object v0, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->DEFAULT_PREFIXES:[Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->findMessageNames([Ljava/lang/Class;[Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p0

    return-object p0
.end method

.method public static findMessageNames([Ljava/lang/Class;[Ljava/lang/String;)Landroid/util/SparseArray;
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 54
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    .line 55
    array-length v3, v0

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v3, :cond_75

    aget-object v6, v0, v5

    .line 56
    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    .line 61
    :try_start_13
    invoke-virtual {v6}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v6
    :try_end_17
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_17} :catch_67

    .line 67
    array-length v7, v6

    const/4 v8, 0x0

    :goto_19
    if-ge v8, v7, :cond_72

    aget-object v9, v6, v8

    .line 68
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v10

    .line 69
    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v11

    const/4 v12, 0x1

    xor-int/2addr v11, v12

    invoke-static {v10}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v10

    xor-int/2addr v10, v12

    or-int/2addr v10, v11

    if-eqz v10, :cond_30

    goto :goto_64

    .line 73
    :cond_30
    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v10

    .line 74
    array-length v11, v1

    const/4 v13, 0x0

    :goto_36
    if-ge v13, v11, :cond_64

    aget-object v14, v1, v13

    .line 76
    invoke-virtual {v10, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_41

    goto :goto_61

    .line 83
    :cond_41
    :try_start_41
    invoke-virtual {v9, v12}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_44
    .catch Ljava/lang/SecurityException; {:try_start_41 .. :try_end_44} :catch_61
    .catch Ljava/lang/IllegalAccessException; {:try_start_41 .. :try_end_44} :catch_61

    const/4 v14, 0x0

    .line 88
    :try_start_45
    invoke-virtual {v9, v14}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v14
    :try_end_49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_45 .. :try_end_49} :catch_64
    .catch Ljava/lang/ExceptionInInitializerError; {:try_start_45 .. :try_end_49} :catch_64
    .catch Ljava/lang/SecurityException; {:try_start_45 .. :try_end_49} :catch_61
    .catch Ljava/lang/IllegalAccessException; {:try_start_45 .. :try_end_49} :catch_61

    .line 97
    :try_start_49
    invoke-virtual {v2, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    if-eqz v15, :cond_5e

    .line 98
    invoke-virtual {v15, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_58

    goto :goto_5e

    .line 99
    :cond_58
    new-instance v4, Landroid/net/connectivity/com/android/internal/util/MessageUtils$DuplicateConstantError;

    invoke-direct {v4, v10, v15, v14}, Landroid/net/connectivity/com/android/internal/util/MessageUtils$DuplicateConstantError;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    throw v4

    .line 102
    :cond_5e
    :goto_5e
    invoke-virtual {v2, v14, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_61
    .catch Ljava/lang/SecurityException; {:try_start_49 .. :try_end_61} :catch_61
    .catch Ljava/lang/IllegalAccessException; {:try_start_49 .. :try_end_61} :catch_61

    :catch_61
    :goto_61
    add-int/lit8 v13, v13, 0x1

    goto :goto_36

    :catch_64
    :cond_64
    :goto_64
    add-int/lit8 v8, v8, 0x1

    goto :goto_19

    .line 63
    :catch_67
    sget-object v4, Landroid/net/connectivity/com/android/internal/util/MessageUtils;->TAG:Ljava/lang/String;

    const-string v6, "Can\'t list fields of class "

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_72
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    :cond_75
    return-object v2
.end method
