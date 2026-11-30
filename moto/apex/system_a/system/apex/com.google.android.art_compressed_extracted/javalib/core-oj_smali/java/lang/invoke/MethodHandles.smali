.class public Ljava/lang/invoke/MethodHandles;
.super Ljava/lang/Object;
.source "MethodHandles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/invoke/MethodHandles$Lookup;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist HANDLES:[Ljava/lang/invoke/MethodHandle;
    .annotation runtime Ljdk/internal/vm/annotation/Stable;
    .end annotation
.end field

.field private static final blacklist IDENTITY_MHS:[Ljava/lang/invoke/MethodHandle;

.field static final blacklist MH_Array_newInstance:I = 0xb

.field static final blacklist MH_LIMIT:I = 0xc

.field static final blacklist MH_arrayIdentity:I = 0x5

.field static final blacklist MH_cast:I = 0x0

.field static final blacklist MH_copyAsPrimitiveArray:I = 0x2

.field static final blacklist MH_countedLoopPred:I = 0x6

.field static final blacklist MH_countedLoopStep:I = 0x7

.field static final blacklist MH_fillNewArray:I = 0x4

.field static final blacklist MH_fillNewTypedArray:I = 0x3

.field static final blacklist MH_initIterator:I = 0x8

.field static final blacklist MH_iterateNext:I = 0xa

.field static final blacklist MH_iteratePred:I = 0x9

.field static final blacklist MH_selectAlternative:I = 0x1

.field private static final blacklist ZERO_MHS:[Ljava/lang/invoke/MethodHandle;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smgetMethodHandleImpl(Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandleImpl;
    .registers 1

    .line 0
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->getMethodHandleImpl(Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandleImpl;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 63
    nop

    .line 3228
    const/16 v0, 0xa

    new-array v1, v0, [Ljava/lang/invoke/MethodHandle;

    sput-object v1, Ljava/lang/invoke/MethodHandles;->IDENTITY_MHS:[Ljava/lang/invoke/MethodHandle;

    .line 3267
    new-array v0, v0, [Ljava/lang/invoke/MethodHandle;

    sput-object v0, Ljava/lang/invoke/MethodHandles;->ZERO_MHS:[Ljava/lang/invoke/MethodHandle;

    .line 5989
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/invoke/MethodHandle;

    sput-object v0, Ljava/lang/invoke/MethodHandles;->HANDLES:[Ljava/lang/invoke/MethodHandle;

    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static whitelist test-api arrayConstructor(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2331
    .local p0, "arrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 2338
    new-instance v0, Ljava/lang/invoke/Transformers$ArrayConstructor;

    invoke-direct {v0, p0}, Ljava/lang/invoke/Transformers$ArrayConstructor;-><init>(Ljava/lang/Class;)V

    return-object v0

    .line 2332
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not an array class: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public static greylist-max-o arrayElementGetter([BI)B
    .registers 3
    .param p0, "array"    # [B
    .param p1, "i"    # I

    .line 2449
    aget-byte v0, p0, p1

    return v0
.end method

.method public static greylist-max-o arrayElementGetter([CI)C
    .registers 3
    .param p0, "array"    # [C
    .param p1, "i"    # I

    .line 2451
    aget-char v0, p0, p1

    return v0
.end method

.method public static greylist-max-o arrayElementGetter([DI)D
    .registers 4
    .param p0, "array"    # [D
    .param p1, "i"    # I

    .line 2456
    aget-wide v0, p0, p1

    return-wide v0
.end method

.method public static greylist-max-o arrayElementGetter([FI)F
    .registers 3
    .param p0, "array"    # [F
    .param p1, "i"    # I

    .line 2455
    aget v0, p0, p1

    return v0
.end method

.method public static greylist-max-o arrayElementGetter([II)I
    .registers 3
    .param p0, "array"    # [I
    .param p1, "i"    # I

    .line 2453
    aget v0, p0, p1

    return v0
.end method

.method public static greylist-max-o arrayElementGetter([JI)J
    .registers 4
    .param p0, "array"    # [J
    .param p1, "i"    # I

    .line 2454
    aget-wide v0, p0, p1

    return-wide v0
.end method

.method private static blacklist arrayElementGetter([Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 3
    .param p0, "array"    # [Ljava/lang/Object;
    .param p1, "i"    # I

    .line 2457
    aget-object v0, p0, p1

    return-object v0
.end method

.method public static whitelist test-api arrayElementGetter(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2422
    .local p0, "arrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->checkClassIsArray(Ljava/lang/Class;)V

    .line 2423
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    .line 2424
    .local v0, "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    const-string v2, "arrayElementGetter"

    const-class v3, Ljava/lang/invoke/MethodHandles;

    if-eqz v1, :cond_29

    .line 2426
    :try_start_11
    sget-object v1, Ljava/lang/invoke/MethodHandles$Lookup;->PUBLIC_LOOKUP:Ljava/lang/invoke/MethodHandles$Lookup;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    .line 2428
    invoke-static {v0, p0, v4}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 2426
    invoke-virtual {v1, v3, v2, v4}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1
    :try_end_21
    .catch Ljava/lang/NoSuchMethodException; {:try_start_11 .. :try_end_21} :catch_22
    .catch Ljava/lang/IllegalAccessException; {:try_start_11 .. :try_end_21} :catch_22

    return-object v1

    .line 2429
    :catch_22
    move-exception v1

    .line 2430
    .local v1, "exception":Ljava/lang/ReflectiveOperationException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2

    .line 2436
    .end local v1    # "exception":Ljava/lang/ReflectiveOperationException;
    :cond_29
    :try_start_29
    const-class v1, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v4}, [Ljava/lang/Class;

    move-result-object v1

    .line 2437
    invoke-virtual {v3, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2440
    .local v1, "arrayElementGetter":Ljava/lang/reflect/Method;
    new-instance v2, Ljava/lang/invoke/MethodHandleImpl;

    .line 2441
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getArtMethod()J

    move-result-wide v3

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    .line 2443
    invoke-static {v0, p0, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v5

    const/4 v6, 0x3

    invoke-direct {v2, v3, v4, v6, v5}, Ljava/lang/invoke/MethodHandleImpl;-><init>(JILjava/lang/invoke/MethodType;)V
    :try_end_49
    .catch Ljava/lang/NoSuchMethodException; {:try_start_29 .. :try_end_49} :catch_4a

    .line 2440
    return-object v2

    .line 2444
    .end local v1    # "arrayElementGetter":Ljava/lang/reflect/Method;
    :catch_4a
    move-exception v1

    .line 2445
    .local v1, "nsme":Ljava/lang/NoSuchMethodException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2
.end method

.method public static greylist-max-o arrayElementGetter([SI)S
    .registers 3
    .param p0, "array"    # [S
    .param p1, "i"    # I

    .line 2452
    aget-short v0, p0, p1

    return v0
.end method

.method public static greylist-max-o arrayElementGetter([ZI)Z
    .registers 3
    .param p0, "array"    # [Z
    .param p1, "i"    # I

    .line 2450
    aget-boolean v0, p0, p1

    return v0
.end method

.method public static whitelist test-api arrayElementSetter(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2471
    .local p0, "arrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->checkClassIsArray(Ljava/lang/Class;)V

    .line 2472
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    .line 2473
    .local v0, "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    const-string v2, "arrayElementSetter"

    const-class v3, Ljava/lang/invoke/MethodHandles;

    if-eqz v1, :cond_2b

    .line 2475
    :try_start_11
    sget-object v1, Ljava/lang/invoke/MethodHandles$Lookup;->PUBLIC_LOOKUP:Ljava/lang/invoke/MethodHandles$Lookup;

    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v0}, [Ljava/lang/Class;

    move-result-object v5

    .line 2477
    invoke-static {v4, p0, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 2475
    invoke-virtual {v1, v3, v2, v4}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1
    :try_end_23
    .catch Ljava/lang/NoSuchMethodException; {:try_start_11 .. :try_end_23} :catch_24
    .catch Ljava/lang/IllegalAccessException; {:try_start_11 .. :try_end_23} :catch_24

    return-object v1

    .line 2478
    :catch_24
    move-exception v1

    .line 2479
    .local v1, "exception":Ljava/lang/ReflectiveOperationException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2

    .line 2484
    .end local v1    # "exception":Ljava/lang/ReflectiveOperationException;
    :cond_2b
    :try_start_2b
    const-class v1, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    filled-new-array {v1, v4, v5}, [Ljava/lang/Class;

    move-result-object v1

    .line 2485
    invoke-virtual {v3, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2488
    .local v1, "arrayElementSetter":Ljava/lang/reflect/Method;
    new-instance v2, Ljava/lang/invoke/MethodHandleImpl;

    .line 2489
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getArtMethod()J

    move-result-wide v3

    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v0}, [Ljava/lang/Class;

    move-result-object v6

    .line 2491
    invoke-static {v5, p0, v6}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v5

    const/4 v6, 0x3

    invoke-direct {v2, v3, v4, v6, v5}, Ljava/lang/invoke/MethodHandleImpl;-><init>(JILjava/lang/invoke/MethodType;)V
    :try_end_4f
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2b .. :try_end_4f} :catch_50

    .line 2488
    return-object v2

    .line 2492
    .end local v1    # "arrayElementSetter":Ljava/lang/reflect/Method;
    :catch_50
    move-exception v1

    .line 2493
    .local v1, "nsme":Ljava/lang/NoSuchMethodException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2
.end method

.method public static greylist-max-o arrayElementSetter([BIB)V
    .registers 3
    .param p0, "array"    # [B
    .param p1, "i"    # I
    .param p2, "val"    # B

    .line 2498
    aput-byte p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([CIC)V
    .registers 3
    .param p0, "array"    # [C
    .param p1, "i"    # I
    .param p2, "val"    # C

    .line 2502
    aput-char p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([DID)V
    .registers 4
    .param p0, "array"    # [D
    .param p1, "i"    # I
    .param p2, "val"    # D

    .line 2512
    aput-wide p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([FIF)V
    .registers 3
    .param p0, "array"    # [F
    .param p1, "i"    # I
    .param p2, "val"    # F

    .line 2510
    aput p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([III)V
    .registers 3
    .param p0, "array"    # [I
    .param p1, "i"    # I
    .param p2, "val"    # I

    .line 2506
    aput p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([JIJ)V
    .registers 4
    .param p0, "array"    # [J
    .param p1, "i"    # I
    .param p2, "val"    # J

    .line 2508
    aput-wide p2, p0, p1

    return-void
.end method

.method private static blacklist arrayElementSetter([Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 3
    .param p0, "array"    # [Ljava/lang/Object;
    .param p1, "i"    # I
    .param p2, "val"    # Ljava/lang/Object;

    .line 2513
    aput-object p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([SIS)V
    .registers 3
    .param p0, "array"    # [S
    .param p1, "i"    # I
    .param p2, "val"    # S

    .line 2504
    aput-short p2, p0, p1

    return-void
.end method

.method public static greylist-max-o arrayElementSetter([ZIZ)V
    .registers 3
    .param p0, "array"    # [Z
    .param p1, "i"    # I
    .param p2, "val"    # Z

    .line 2500
    aput-boolean p2, p0, p1

    return-void
.end method

.method public static whitelist test-api arrayElementVarHandle(Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/VarHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2570
    .local p0, "arrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->checkClassIsArray(Ljava/lang/Class;)V

    .line 2571
    invoke-static {p0}, Ljava/lang/invoke/ArrayElementVarHandle;->create(Ljava/lang/Class;)Ljava/lang/invoke/ArrayElementVarHandle;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist arrayLength([B)I
    .registers 2
    .param p0, "array"    # [B

    .line 2387
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([C)I
    .registers 2
    .param p0, "array"    # [C

    .line 2389
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([D)I
    .registers 2
    .param p0, "array"    # [D

    .line 2394
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([F)I
    .registers 2
    .param p0, "array"    # [F

    .line 2393
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([I)I
    .registers 2
    .param p0, "array"    # [I

    .line 2391
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([J)I
    .registers 2
    .param p0, "array"    # [J

    .line 2392
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([Ljava/lang/Object;)I
    .registers 2
    .param p0, "array"    # [Ljava/lang/Object;

    .line 2395
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([S)I
    .registers 2
    .param p0, "array"    # [S

    .line 2390
    array-length v0, p0

    return v0
.end method

.method private static blacklist arrayLength([Z)I
    .registers 2
    .param p0, "array"    # [Z

    .line 2388
    array-length v0, p0

    return v0
.end method

.method public static whitelist test-api arrayLength(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2361
    .local p0, "arrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 2364
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    .line 2365
    .local v0, "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_12

    move-object v1, p0

    goto :goto_14

    :cond_12
    const-class v1, [Ljava/lang/Object;

    .line 2368
    .local v1, "reducedArrayType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_14
    :try_start_14
    const-class v2, Ljava/lang/invoke/MethodHandles;

    const-string v3, "arrayLength"

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v4

    .line 2369
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 2371
    .local v2, "arrayLength":Ljava/lang/reflect/Method;
    new-instance v3, Ljava/lang/invoke/MethodHandleImpl;

    .line 2372
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getArtMethod()J

    move-result-wide v4

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 2374
    invoke-static {v6, p0}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v6

    const/4 v7, 0x3

    invoke-direct {v3, v4, v5, v7, v6}, Ljava/lang/invoke/MethodHandleImpl;-><init>(JILjava/lang/invoke/MethodType;)V
    :try_end_30
    .catch Ljava/lang/NoSuchMethodException; {:try_start_14 .. :try_end_30} :catch_31

    .line 2371
    return-object v3

    .line 2375
    .end local v2    # "arrayLength":Ljava/lang/reflect/Method;
    :catch_31
    move-exception v2

    .line 2376
    .local v2, "nsme":Ljava/lang/NoSuchMethodException;
    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v3

    .line 2362
    .end local v0    # "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "reducedArrayType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "nsme":Ljava/lang/NoSuchMethodException;
    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not an array class: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static blacklist buildCommonSuffix(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Ljava/util/List;
    .registers 10
    .param p4, "cpSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 4766
    .local p0, "init":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p1, "step":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p2, "pred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p3, "fini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/util/List;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v2, 0x1

    aput-object p2, v0, v2

    const/4 v3, 0x2

    aput-object p3, v0, v3

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {v0, p4}, Ljava/lang/invoke/MethodHandles;->longestParameterList(Ljava/util/stream/Stream;I)Ljava/util/List;

    move-result-object v0

    .line 4767
    .local v0, "longest1":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    invoke-static {v4, v1}, Ljava/lang/invoke/MethodHandles;->longestParameterList(Ljava/util/stream/Stream;I)Ljava/util/List;

    move-result-object v4

    .line 4768
    .local v4, "longest2":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    new-array v3, v3, [Ljava/util/List;

    aput-object v0, v3, v1

    aput-object v4, v3, v2

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/invoke/MethodHandles;->longestParameterList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public static whitelist test-api byteArrayViewVarHandle(Ljava/lang/Class;Ljava/nio/ByteOrder;)Ljava/lang/invoke/VarHandle;
    .registers 3
    .param p1, "byteOrder"    # Ljava/nio/ByteOrder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/nio/ByteOrder;",
            ")",
            "Ljava/lang/invoke/VarHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2653
    .local p0, "viewArrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->checkClassIsArray(Ljava/lang/Class;)V

    .line 2654
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->checkTypeIsViewable(Ljava/lang/Class;)V

    .line 2655
    invoke-static {p0, p1}, Ljava/lang/invoke/ByteArrayViewVarHandle;->create(Ljava/lang/Class;Ljava/nio/ByteOrder;)Ljava/lang/invoke/ByteArrayViewVarHandle;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api byteBufferViewVarHandle(Ljava/lang/Class;Ljava/nio/ByteOrder;)Ljava/lang/invoke/VarHandle;
    .registers 3
    .param p1, "byteOrder"    # Ljava/nio/ByteOrder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/nio/ByteOrder;",
            ")",
            "Ljava/lang/invoke/VarHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 2741
    .local p0, "viewArrayClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->checkClassIsArray(Ljava/lang/Class;)V

    .line 2742
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->checkTypeIsViewable(Ljava/lang/Class;)V

    .line 2743
    invoke-static {p0, p1}, Ljava/lang/invoke/ByteBufferViewVarHandle;->create(Ljava/lang/Class;Ljava/nio/ByteOrder;)Ljava/lang/invoke/ByteBufferViewVarHandle;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api catchException(Ljava/lang/invoke/MethodHandle;Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 9
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "handler"    # Ljava/lang/invoke/MethodHandle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/Throwable;",
            ">;",
            "Ljava/lang/invoke/MethodHandle;",
            ")",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 4300
    .local p1, "exType":Ljava/lang/Class;, "Ljava/lang/Class<+Ljava/lang/Throwable;>;"
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 4301
    .local v0, "ttype":Ljava/lang/invoke/MethodType;
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 4302
    .local v1, "htype":Ljava/lang/invoke/MethodType;
    const-class v2, Ljava/lang/Throwable;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_61

    .line 4304
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v2

    const/4 v3, 0x1

    nop

    if-lt v2, v3, :cond_4b

    .line 4305
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 4307
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v5

    if-ne v4, v5, :cond_44

    .line 4309
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v4

    invoke-static {p2, v3, v4, v2, v3}, Ljava/lang/invoke/MethodHandles;->dropArgumentsToMatch(Ljava/lang/invoke/MethodHandle;ILjava/util/List;IZ)Ljava/lang/invoke/MethodHandle;

    move-result-object p2

    .line 4310
    if-eqz p2, :cond_3d

    .line 4315
    new-instance v2, Ljava/lang/invoke/Transformers$CatchException;

    invoke-direct {v2, p0, p2, p1}, Ljava/lang/invoke/Transformers$CatchException;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/Class;)V

    return-object v2

    .line 4311
    :cond_3d
    const-string v2, "target and handler types"

    invoke-static {v2, v0, v1}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 4308
    :cond_44
    const-string v2, "target and handler return types"

    invoke-static {v2, v0, v1}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 4306
    :cond_4b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handler does not accept exception type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 4303
    :cond_61
    new-instance v2, Ljava/lang/ClassCastException;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static greylist-max-o checkClassIsArray(Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 2382
    .local p0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2385
    return-void

    .line 2383
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not an array type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static greylist-max-o checkTypeIsViewable(Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 2398
    .local p0, "componentType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_18

    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_18

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_18

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_18

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_18

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_19

    :cond_18
    goto :goto_30

    .line 2406
    :cond_19
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Component type not supported: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2404
    :goto_30
    return-void
.end method

.method public static whitelist test-api collectArguments(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "filter"    # Ljava/lang/invoke/MethodHandle;

    .line 3874
    invoke-static {p0, p1, p2}, Ljava/lang/invoke/MethodHandles;->collectArgumentsChecks(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3875
    .local v0, "newType":Ljava/lang/invoke/MethodType;
    new-instance v1, Ljava/lang/invoke/Transformers$CollectArguments;

    invoke-direct {v1, p0, p2, p1, v0}, Ljava/lang/invoke/Transformers$CollectArguments;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodType;)V

    return-object v1
.end method

.method private static greylist-max-o collectArgumentsChecks(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodType;
    .registers 9
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "filter"    # Ljava/lang/invoke/MethodHandle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 3879
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3880
    .local v0, "targetType":Ljava/lang/invoke/MethodType;
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 3881
    .local v1, "filterType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v2

    .line 3882
    .local v2, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->ptypes()[Ljava/lang/Class;

    move-result-object v3

    .line 3883
    .local v3, "filterArgs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-ltz p1, :cond_47

    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v2, v4, :cond_1c

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v4

    if-gt p1, v4, :cond_47

    :cond_1c
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq v2, v4, :cond_26

    .line 3884
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v4

    if-ge p1, v4, :cond_47

    .line 3887
    :cond_26
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v2, v4, :cond_2f

    .line 3888
    invoke-virtual {v0, p1, v3}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    return-object v4

    .line 3890
    :cond_2f
    invoke-virtual {v0, p1}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v4

    if-ne v2, v4, :cond_40

    .line 3893
    add-int/lit8 v4, p1, 0x1

    invoke-virtual {v0, p1, v4}, Ljava/lang/invoke/MethodType;->dropParameterTypes(II)Ljava/lang/invoke/MethodType;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    return-object v4

    .line 3891
    :cond_40
    const-string v4, "target and filter types do not match"

    invoke-static {v4, v0, v1}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 3885
    :cond_47
    const-string v4, "position is out of range for target"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, p0, v5}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4
.end method

.method public static whitelist test-api constant(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;
    .registers 6
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3143
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 3144
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_2f

    .line 3146
    invoke-static {p0}, Lsun/invoke/util/Wrapper;->forPrimitiveType(Ljava/lang/Class;)Lsun/invoke/util/Wrapper;

    move-result-object v0

    .line 3147
    .local v0, "w":Lsun/invoke/util/Wrapper;
    invoke-virtual {v0, p1, p0}, Lsun/invoke/util/Wrapper;->convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 3148
    invoke-virtual {v0}, Lsun/invoke/util/Wrapper;->zero()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 3149
    invoke-static {v0, p0}, Ljava/lang/invoke/MethodHandles;->zero(Lsun/invoke/util/Wrapper;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 3150
    :cond_21
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->identity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    const/4 v2, 0x0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 3145
    .end local v0    # "w":Lsun/invoke/util/Wrapper;
    :cond_2f
    const-string v0, "void type"

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 3152
    :cond_36
    if-nez p1, :cond_3f

    .line 3153
    sget-object v0, Lsun/invoke/util/Wrapper;->OBJECT:Lsun/invoke/util/Wrapper;

    invoke-static {v0, p0}, Ljava/lang/invoke/MethodHandles;->zero(Lsun/invoke/util/Wrapper;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0

    .line 3154
    :cond_3f
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->identity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/invoke/MethodHandle;->bindTo(Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist copyTypes([Ljava/lang/Object;)Ljava/util/List;
    .registers 3
    .param p0, "array"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 3412
    array-length v0, p0

    const-class v1, [Ljava/lang/Class;

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Class;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api countedLoop(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 4
    .param p0, "iterations"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "body"    # Ljava/lang/invoke/MethodHandle;

    .line 5210
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->empty(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    invoke-static {v0, p0, p1, p2}, Ljava/lang/invoke/MethodHandles;->countedLoop(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api countedLoop(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 14
    .param p0, "start"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "end"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p3, "body"    # Ljava/lang/invoke/MethodHandle;

    .line 5334
    invoke-static {p0, p1, p2, p3}, Ljava/lang/invoke/MethodHandles;->countedLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    .line 5335
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    .line 5336
    .local v0, "counterType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 5337
    .local v1, "limitType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p3}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v2

    .line 5341
    .local v2, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/invoke/MethodHandles;->getConstantHandle(I)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    .line 5342
    .local v3, "incr":Ljava/lang/invoke/MethodHandle;
    const/4 v4, 0x6

    invoke-static {v4}, Ljava/lang/invoke/MethodHandles;->getConstantHandle(I)Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    .line 5343
    .local v4, "pred":Ljava/lang/invoke/MethodHandle;
    const/4 v5, 0x0

    .line 5344
    .local v5, "retv":Ljava/lang/invoke/MethodHandle;
    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    if-eq v2, v6, :cond_48

    .line 5345
    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v6

    const/4 v8, 0x1

    invoke-static {v3, v8, v6}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    .line 5346
    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {v4, v8, v6}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    .line 5347
    invoke-static {v2}, Ljava/lang/invoke/MethodHandles;->identity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v6

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v8

    invoke-static {v6, v7, v8}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    .line 5349
    :cond_48
    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v6

    invoke-static {p3, v7, v6}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object p3

    .line 5351
    const/4 v6, 0x0

    filled-new-array {p1, v6, v4, v5}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v6

    .line 5352
    .local v6, "loopLimit":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {p2, p3}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v7

    .line 5353
    .local v7, "bodyClause":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {p0, v3}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v8

    .line 5354
    .local v8, "indexVar":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {v6, v7, v8}, [[Ljava/lang/invoke/MethodHandle;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/invoke/MethodHandles;->loop([[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v9

    return-object v9
.end method

.method private static blacklist countedLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V
    .registers 14
    .param p0, "start"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "end"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p3, "body"    # Ljava/lang/invoke/MethodHandle;

    .line 5358
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5359
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5360
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5361
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    .line 5362
    .local v0, "counterType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_f8

    .line 5365
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    if-ne v1, v0, :cond_e5

    .line 5369
    invoke-virtual {p3}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 5370
    .local v1, "bodyType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v2

    .line 5371
    .local v2, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v3

    .line 5373
    .local v3, "innerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    if-ne v2, v4, :cond_32

    move v4, v5

    goto :goto_33

    :cond_32
    const/4 v4, 0x1

    .line 5374
    .local v4, "vsize":I
    :goto_33
    const-string v6, "body function"

    if-eqz v4, :cond_43

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-eqz v7, :cond_44

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_44

    :cond_43
    goto :goto_51

    .line 5376
    :cond_44
    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v5

    .line 5377
    .local v5, "expected":Ljava/lang/invoke/MethodType;
    invoke-static {v6, v1, v5}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 5378
    .end local v5    # "expected":Ljava/lang/invoke/MethodType;
    :goto_51
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-le v7, v4, :cond_d8

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_d8

    .line 5383
    add-int/lit8 v6, v4, 0x1

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v3, v6, v7}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v6

    .line 5384
    .local v6, "outerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_7f

    .line 5386
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v6

    .line 5387
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v1, v7, v6}, Ljava/lang/invoke/MethodType;->insertParameterTypes(ILjava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v3

    .line 5389
    :cond_7f
    invoke-static {v0, v6}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v7

    .line 5390
    .local v7, "expected":Ljava/lang/invoke/MethodType;
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    invoke-virtual {v8, v5, v6}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_cd

    .line 5393
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v9

    if-eq v8, v9, :cond_ad

    .line 5394
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    invoke-virtual {v8, v5, v6}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_a2

    goto :goto_ad

    .line 5395
    :cond_a2
    const-string v5, "end parameter types"

    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    invoke-static {v5, v8, v7}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 5397
    :cond_ad
    :goto_ad
    if-eqz p2, :cond_cc

    .line 5398
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    .line 5399
    .local v8, "initType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v8}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v9

    nop

    if-ne v9, v2, :cond_c1

    .line 5400
    invoke-virtual {v8, v5, v6}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_c1

    goto :goto_cc

    .line 5401
    :cond_c1
    const-string v5, "loop initializer"

    invoke-static {v2, v6}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v9

    invoke-static {v5, v8, v9}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 5404
    .end local v8    # "initType":Ljava/lang/invoke/MethodType;
    :cond_cc
    :goto_cc
    return-void

    .line 5391
    :cond_cd
    const-string v5, "start parameter types"

    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    invoke-static {v5, v8, v7}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 5380
    .end local v6    # "outerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    .end local v7    # "expected":Ljava/lang/invoke/MethodType;
    :cond_d8
    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v5

    .line 5381
    .restart local v5    # "expected":Ljava/lang/invoke/MethodType;
    invoke-static {v6, v1, v5}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 5366
    .end local v1    # "bodyType":Ljava/lang/invoke/MethodType;
    .end local v2    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "innerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    .end local v4    # "vsize":I
    .end local v5    # "expected":Ljava/lang/invoke/MethodType;
    :cond_e5
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/invoke/MethodType;->changeReturnType(Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 5367
    .local v1, "expected":Ljava/lang/invoke/MethodType;
    const-string v2, "end function"

    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v3

    invoke-static {v2, v3, v1}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 5363
    .end local v1    # "expected":Ljava/lang/invoke/MethodType;
    :cond_f8
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v1, v2}, Ljava/lang/invoke/MethodType;->changeReturnType(Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 5364
    .restart local v1    # "expected":Ljava/lang/invoke/MethodType;
    const-string v2, "start function"

    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v3

    invoke-static {v2, v3, v1}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public static blacklist countedLoopPredicate(II)Z
    .registers 3
    .param p0, "limit"    # I
    .param p1, "counter"    # I

    .line 5900
    if-ge p1, p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method public static blacklist countedLoopStep(II)I
    .registers 3
    .param p0, "limit"    # I
    .param p1, "counter"    # I

    .line 5914
    add-int/lit8 v0, p1, 0x1

    return v0
.end method

.method public static whitelist test-api doWhileLoop(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 6
    .param p0, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "body"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "pred"    # Ljava/lang/invoke/MethodHandle;

    .line 5026
    invoke-static {p0, p2, p1}, Ljava/lang/invoke/MethodHandles;->whileLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    .line 5027
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->identityOrVoid(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 5028
    .local v0, "fini":Ljava/lang/invoke/MethodHandle;
    filled-new-array {p0, p1, p2, v0}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    .line 5029
    .local v1, "clause":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {v1}, [[Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/invoke/MethodHandles;->loop([[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    return-object v2
.end method

.method private static greylist-max-o dropArgumentChecks(Ljava/lang/invoke/MethodType;ILjava/util/List;)I
    .registers 10
    .param p0, "oldType"    # Ljava/lang/invoke/MethodType;
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodType;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)I"
        }
    .end annotation

    .line 3434
    .local p2, "valueTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 3435
    .local v0, "dropped":I
    invoke-static {v0}, Ljava/lang/invoke/MethodType;->checkSlotCount(I)V

    .line 3436
    invoke-virtual {p0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    .line 3437
    .local v1, "outargs":I
    add-int v2, v1, v0

    .line 3438
    .local v2, "inargs":I
    if-ltz p1, :cond_12

    if-gt p1, v1, :cond_12

    .line 3442
    return v0

    .line 3439
    :cond_12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no argument type to remove"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3440
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {p0, v4, p2, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3439
    invoke-static {v3}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method public static whitelist test-api dropArguments(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;
    .registers 4
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3408
    .local p2, "valueTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->copyTypes([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ljava/lang/invoke/MethodHandles;->dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api dropArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 4
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "I[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3494
    .local p2, "valueTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {p2}, Ljava/lang/invoke/MethodHandles;->copyTypes([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ljava/lang/invoke/MethodHandles;->dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;
    .registers 7
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3417
    .local p2, "valueTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3418
    .local v0, "oldType":Ljava/lang/invoke/MethodType;
    invoke-static {v0, p1, p2}, Ljava/lang/invoke/MethodHandles;->dropArgumentChecks(Ljava/lang/invoke/MethodType;ILjava/util/List;)I

    move-result v1

    .line 3419
    .local v1, "dropped":I
    invoke-virtual {v0, p1, p2}, Ljava/lang/invoke/MethodType;->insertParameterTypes(ILjava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v2

    .line 3420
    .local v2, "newType":Ljava/lang/invoke/MethodType;
    if-nez v1, :cond_f

    return-object p0

    .line 3430
    :cond_f
    new-instance v3, Ljava/lang/invoke/Transformers$DropArguments;

    invoke-direct {v3, v2, p0, p1, v1}, Ljava/lang/invoke/Transformers$DropArguments;-><init>(Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;II)V

    return-object v3
.end method

.method public static whitelist test-api dropArgumentsToMatch(Ljava/lang/invoke/MethodHandle;ILjava/util/List;I)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "skip"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;I)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3602
    .local p2, "newTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3603
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3604
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Ljava/lang/invoke/MethodHandles;->dropArgumentsToMatch(Ljava/lang/invoke/MethodHandle;ILjava/util/List;IZ)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist dropArgumentsToMatch(Ljava/lang/invoke/MethodHandle;ILjava/util/List;IZ)Ljava/lang/invoke/MethodHandle;
    .registers 12
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "skip"    # I
    .param p3, "pos"    # I
    .param p4, "nullOnFailure"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;IZ)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3500
    .local p2, "newTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->copyTypes([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 3501
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v0

    .line 3502
    .local v0, "oldTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 3503
    .local v1, "match":I
    if-eqz p1, :cond_2b

    .line 3504
    if-ltz p1, :cond_20

    if-gt p1, v1, :cond_20

    .line 3507
    invoke-interface {v0, p1, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    .line 3508
    sub-int/2addr v1, p1

    goto :goto_2b

    .line 3505
    :cond_20
    const-string v2, "illegal skip"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3, p0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 3510
    :cond_2b
    :goto_2b
    move-object v2, p2

    .line 3511
    .local v2, "addTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 3512
    .local v3, "add":I
    if-eqz p3, :cond_47

    .line 3513
    if-ltz p3, :cond_3c

    if-gt p3, v3, :cond_3c

    .line 3516
    invoke-interface {v2, p3, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    .line 3517
    sub-int/2addr v3, p3

    .line 3518
    goto :goto_47

    .line 3514
    :cond_3c
    const-string v4, "illegal pos"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5, p2}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 3521
    :cond_47
    :goto_47
    if-gt v1, v3, :cond_54

    const/4 v4, 0x0

    invoke-interface {v2, v4, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_55

    :cond_54
    goto :goto_6f

    .line 3527
    :cond_55
    invoke-interface {v2, v1, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    .line 3528
    sub-int/2addr v3, v1

    .line 3529
    nop

    .line 3532
    move-object v5, p0

    .line 3533
    .local v5, "adapter":Ljava/lang/invoke/MethodHandle;
    if-lez v3, :cond_64

    .line 3534
    add-int v6, p1, v1

    invoke-static {v5, v6, v2}, Ljava/lang/invoke/MethodHandles;->dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    .line 3537
    :cond_64
    if-lez p3, :cond_6e

    .line 3538
    invoke-interface {p2, v4, p3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v4

    invoke-static {v5, p1, v4}, Ljava/lang/invoke/MethodHandles;->dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    .line 3541
    :cond_6e
    return-object v5

    .line 3522
    .end local v5    # "adapter":Ljava/lang/invoke/MethodHandle;
    :goto_6f
    if-eqz p4, :cond_73

    .line 3523
    const/4 v4, 0x0

    return-object v4

    .line 3525
    :cond_73
    const-string v4, "argument lists do not match"

    invoke-static {v4, v0, p2}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4
.end method

.method public static whitelist test-api dropReturn(Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;

    .line 3617
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3618
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3619
    .local v0, "oldType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 3620
    .local v1, "oldReturnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_10

    .line 3621
    return-object p0

    .line 3623
    :cond_10
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/invoke/MethodType;->changeReturnType(Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v2

    .line 3629
    .local v2, "newType":Ljava/lang/invoke/MethodType;
    invoke-virtual {p0, v2}, Ljava/lang/invoke/MethodHandle;->asType(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    return-object v3
.end method

.method public static whitelist test-api empty(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;
    .registers 4
    .param p0, "type"    # Ljava/lang/invoke/MethodType;

    .line 3224
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3225
    invoke-virtual {p0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->zero(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api exactInvoker(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .param p0, "type"    # Ljava/lang/invoke/MethodType;

    .line 2843
    new-instance v0, Ljava/lang/invoke/Transformers$Invoker;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ljava/lang/invoke/Transformers$Invoker;-><init>(Ljava/lang/invoke/MethodType;Z)V

    return-object v0
.end method

.method public static whitelist test-api explicitCastArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "newType"    # Ljava/lang/invoke/MethodType;

    .line 3006
    invoke-static {p0, p1}, Ljava/lang/invoke/MethodHandles;->explicitCastArgumentsChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)V

    .line 3008
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3009
    .local v0, "oldType":Ljava/lang/invoke/MethodType;
    if-ne v0, p1, :cond_a

    return-object p0

    .line 3010
    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/invoke/MethodType;->explicitCastEquivalentToAsType(Ljava/lang/invoke/MethodType;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 3011
    const-class v1, Ljava/lang/invoke/Transformers$Transformer;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 3016
    new-instance v1, Ljava/lang/invoke/Transformers$ExplicitCastArguments;

    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->asFixedArity()Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ljava/lang/invoke/Transformers$ExplicitCastArguments;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)V

    return-object v1

    .line 3019
    :cond_26
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->asFixedArity()Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/invoke/MethodHandle;->asType(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 3022
    :cond_2f
    new-instance v1, Ljava/lang/invoke/Transformers$ExplicitCastArguments;

    invoke-direct {v1, p0, p1}, Ljava/lang/invoke/Transformers$ExplicitCastArguments;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)V

    return-object v1
.end method

.method private static greylist-max-o explicitCastArgumentsChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)V
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "newType"    # Ljava/lang/invoke/MethodType;

    .line 3026
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    if-ne v0, v1, :cond_f

    .line 3030
    return-void

    .line 3027
    :cond_f
    new-instance v0, Ljava/lang/invoke/WrongMethodTypeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cannot explicitly cast "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/invoke/WrongMethodTypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist fillParameterTypes(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;"
        }
    .end annotation

    .line 4804
    .local p0, "hs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p1, "targetParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda25;

    invoke-direct {v1, p1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda25;-><init>(Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 4808
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 4804
    return-object v0
.end method

.method static blacklist filterArgument(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "filter"    # Ljava/lang/invoke/MethodHandle;

    .line 3738
    invoke-static {p0, p1, p2}, Ljava/lang/invoke/MethodHandles;->filterArgumentChecks(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)V

    .line 3748
    new-instance v0, Ljava/lang/invoke/Transformers$FilterArguments;

    filled-new-array {p2}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    invoke-direct {v0, p0, p1, v1}, Ljava/lang/invoke/Transformers$FilterArguments;-><init>(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/invoke/MethodHandle;)V

    return-object v0
.end method

.method private static greylist-max-o filterArgumentChecks(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)V
    .registers 7
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "filter"    # Ljava/lang/invoke/MethodHandle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 3759
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3760
    .local v0, "targetType":Ljava/lang/invoke/MethodType;
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 3761
    .local v1, "filterType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1a

    .line 3762
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, p1}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_1a

    .line 3764
    return-void

    .line 3763
    :cond_1a
    const-string v2, "target and filter types do not match"

    invoke-static {v2, v0, v1}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public static varargs whitelist test-api filterArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 8
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "filters"    # [Ljava/lang/invoke/MethodHandle;

    .line 3711
    invoke-static {p0, p1, p2}, Ljava/lang/invoke/MethodHandles;->filterArgumentsCheckArity(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/invoke/MethodHandle;)V

    .line 3712
    move-object v0, p0

    .line 3722
    .local v0, "adapter":Ljava/lang/invoke/MethodHandle;
    const/4 v1, 0x0

    .line 3723
    .local v1, "hasNonNullFilter":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    array-length v3, p2

    if-ge v2, v3, :cond_16

    .line 3724
    aget-object v3, p2, v2

    .line 3725
    .local v3, "filter":Ljava/lang/invoke/MethodHandle;
    if-eqz v3, :cond_13

    .line 3726
    const/4 v1, 0x1

    .line 3727
    add-int v4, v2, p1

    invoke-static {p0, v4, v3}, Ljava/lang/invoke/MethodHandles;->filterArgumentChecks(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)V

    .line 3723
    .end local v3    # "filter":Ljava/lang/invoke/MethodHandle;
    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_16
    nop

    .line 3730
    .end local v2    # "i":I
    if-nez v1, :cond_1a

    .line 3731
    return-object p0

    .line 3733
    :cond_1a
    new-instance v2, Ljava/lang/invoke/Transformers$FilterArguments;

    invoke-direct {v2, p0, p1, p2}, Ljava/lang/invoke/Transformers$FilterArguments;-><init>(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/invoke/MethodHandle;)V

    return-object v2
.end method

.method private static greylist-max-o filterArgumentsCheckArity(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/invoke/MethodHandle;)V
    .registers 6
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "filters"    # [Ljava/lang/invoke/MethodHandle;

    .line 3752
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3753
    .local v0, "targetType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    .line 3754
    .local v1, "maxPos":I
    array-length v2, p2

    add-int/2addr v2, p1

    if-gt v2, v1, :cond_d

    .line 3756
    return-void

    .line 3755
    :cond_d
    const-string v2, "too many filters"

    invoke-static {v2}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public static whitelist test-api filterReturnValue(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "filter"    # Ljava/lang/invoke/MethodHandle;

    .line 3962
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3963
    .local v0, "targetType":Ljava/lang/invoke/MethodType;
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 3964
    .local v1, "filterType":Ljava/lang/invoke/MethodType;
    invoke-static {v0, v1}, Ljava/lang/invoke/MethodHandles;->filterReturnValueChecks(Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;)V

    .line 3972
    new-instance v2, Ljava/lang/invoke/Transformers$FilterReturnValue;

    invoke-direct {v2, p0, p1}, Ljava/lang/invoke/Transformers$FilterReturnValue;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    return-object v2
.end method

.method private static greylist-max-o filterReturnValueChecks(Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;)V
    .registers 5
    .param p0, "targetType"    # Ljava/lang/invoke/MethodType;
    .param p1, "filterType"    # Ljava/lang/invoke/MethodType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 3976
    invoke-virtual {p0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    .line 3977
    .local v0, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    .line 3978
    .local v1, "filterValues":I
    if-nez v1, :cond_f

    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_1a

    goto :goto_19

    .line 3980
    :cond_f
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v2

    if-ne v0, v2, :cond_1a

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1a

    .line 3982
    :goto_19
    return-void

    .line 3981
    :cond_1a
    const-string v2, "target and filter types do not match"

    invoke-static {v2, p0, p1}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method private static blacklist fixArities(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;"
        }
    .end annotation

    .line 4812
    .local p0, "hs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda18;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda18;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private static greylist-max-o foldArgumentChecks(ILjava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;)Ljava/lang/Class;
    .registers 11
    .param p0, "foldPos"    # I
    .param p1, "targetType"    # Ljava/lang/invoke/MethodType;
    .param p2, "combinerType"    # Ljava/lang/invoke/MethodType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/invoke/MethodType;",
            "Ljava/lang/invoke/MethodType;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 4166
    invoke-virtual {p2}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    .line 4167
    .local v0, "foldArgs":I
    invoke-virtual {p2}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 4168
    .local v1, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_10

    move v2, v3

    goto :goto_11

    :cond_10
    move v2, v4

    .line 4169
    .local v2, "foldVals":I
    :goto_11
    add-int v5, p0, v2

    .line 4170
    .local v5, "afterInsertPos":I
    invoke-virtual {p1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v6

    add-int v7, v5, v0

    if-lt v6, v7, :cond_1c

    move v3, v4

    .line 4171
    .local v3, "ok":Z
    :cond_1c
    if-eqz v3, :cond_32

    .line 4172
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1f
    if-ge v4, v0, :cond_32

    .line 4173
    invoke-virtual {p2, v4}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v6

    add-int v7, v4, v5

    invoke-virtual {p1, v7}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v7

    if-eq v6, v7, :cond_2f

    .line 4174
    const/4 v3, 0x0

    .line 4175
    goto :goto_32

    .line 4172
    :cond_2f
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 4179
    .end local v4    # "i":I
    :cond_32
    :goto_32
    if-eqz v3, :cond_41

    if-eqz v2, :cond_41

    invoke-virtual {p2}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p1, p0}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v6

    if-eq v4, v6, :cond_41

    .line 4180
    const/4 v3, 0x0

    .line 4181
    :cond_41
    if-eqz v3, :cond_44

    .line 4183
    return-object v1

    .line 4182
    :cond_44
    const-string v4, "target and combiner types"

    invoke-static {v4, p1, p2}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4
.end method

.method public static whitelist test-api foldArguments(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 7
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "combiner"    # Ljava/lang/invoke/MethodHandle;

    .line 4148
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 4149
    .local v0, "targetType":Ljava/lang/invoke/MethodType;
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 4150
    .local v1, "combinerType":Ljava/lang/invoke/MethodType;
    invoke-static {p1, v0, v1}, Ljava/lang/invoke/MethodHandles;->foldArgumentChecks(ILjava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;)Ljava/lang/Class;

    move-result-object v2

    .line 4162
    .local v2, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v3, Ljava/lang/invoke/Transformers$FoldArguments;

    invoke-direct {v3, p0, p1, p2}, Ljava/lang/invoke/Transformers$FoldArguments;-><init>(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)V

    return-object v3
.end method

.method public static whitelist test-api foldArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "combiner"    # Ljava/lang/invoke/MethodHandle;

    .line 4073
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Ljava/lang/invoke/MethodHandles;->foldArguments(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method static blacklist getConstantHandle(I)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .param p0, "idx"    # I

    .line 5971
    sget-object v0, Ljava/lang/invoke/MethodHandles;->HANDLES:[Ljava/lang/invoke/MethodHandle;

    aget-object v0, v0, p0

    .line 5972
    .local v0, "handle":Ljava/lang/invoke/MethodHandle;
    if-eqz v0, :cond_7

    .line 5973
    return-object v0

    .line 5975
    :cond_7
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->makeConstantHandle(I)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/lang/invoke/MethodHandles;->setCachedHandle(ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1
.end method

.method private static greylist-max-o getMethodHandleImpl(Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandleImpl;
    .registers 4
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;

    .line 2295
    instance-of v0, p0, Ljava/lang/invoke/Transformers$Construct;

    if-eqz v0, :cond_b

    .line 2296
    move-object v0, p0

    check-cast v0, Ljava/lang/invoke/Transformers$Construct;

    invoke-virtual {v0}, Ljava/lang/invoke/Transformers$Construct;->getConstructorHandle()Ljava/lang/invoke/MethodHandle;

    move-result-object p0

    .line 2301
    :cond_b
    instance-of v0, p0, Ljava/lang/invoke/Transformers$VarargsCollector;

    if-eqz v0, :cond_13

    .line 2302
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->asFixedArity()Ljava/lang/invoke/MethodHandle;

    move-result-object p0

    .line 2305
    :cond_13
    instance-of v0, p0, Ljava/lang/invoke/MethodHandleImpl;

    if-eqz v0, :cond_1b

    .line 2306
    move-object v0, p0

    check-cast v0, Ljava/lang/invoke/MethodHandleImpl;

    return-object v0

    .line 2309
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is not a direct handle"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api guardWithTest(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 11
    .param p0, "test"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "fallback"    # Ljava/lang/invoke/MethodHandle;

    .line 4222
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 4223
    .local v0, "gtype":Ljava/lang/invoke/MethodType;
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 4224
    .local v1, "ttype":Ljava/lang/invoke/MethodType;
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    .line 4225
    .local v2, "ftype":Ljava/lang/invoke/MethodType;
    if-ne v1, v2, :cond_69

    .line 4227
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_53

    .line 4229
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v3

    .line 4230
    .local v3, "targs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v4

    .line 4231
    .local v4, "gargs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4d

    .line 4232
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    .local v5, "gpc":I
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    .line 4233
    .local v6, "tpc":I
    if-ge v5, v6, :cond_46

    const/4 v7, 0x0

    invoke-interface {v3, v7, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_46

    .line 4235
    invoke-interface {v3, v5, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v7

    invoke-static {p0, v5, v7}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object p0

    .line 4236
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    goto :goto_4d

    .line 4234
    :cond_46
    const-string v7, "target and test types"

    invoke-static {v7, v1, v0}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v7

    throw v7

    .line 4239
    .end local v5    # "gpc":I
    .end local v6    # "tpc":I
    :cond_4d
    :goto_4d
    new-instance v5, Ljava/lang/invoke/Transformers$GuardWithTest;

    invoke-direct {v5, p0, p1, p2}, Ljava/lang/invoke/Transformers$GuardWithTest;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    return-object v5

    .line 4228
    .end local v3    # "targs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    .end local v4    # "gargs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    :cond_53
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "guard type is not a predicate "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 4226
    :cond_69
    const-string v3, "target and fallback types"

    invoke-static {v3, v1, v2}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method public static greylist-max-o identity(B)B
    .registers 1
    .param p0, "val"    # B

    .line 3247
    return p0
.end method

.method public static greylist-max-o identity(C)C
    .registers 1
    .param p0, "val"    # C

    .line 3249
    return p0
.end method

.method public static greylist-max-o identity(D)D
    .registers 2
    .param p0, "val"    # D

    .line 3254
    return-wide p0
.end method

.method public static greylist-max-o identity(F)F
    .registers 1
    .param p0, "val"    # F

    .line 3253
    return p0
.end method

.method public static greylist-max-o identity(I)I
    .registers 1
    .param p0, "val"    # I

    .line 3251
    return p0
.end method

.method public static greylist-max-o identity(J)J
    .registers 2
    .param p0, "val"    # J

    .line 3252
    return-wide p0
.end method

.method public static whitelist test-api identity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3168
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3169
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {p0}, Lsun/invoke/util/Wrapper;->forPrimitiveType(Ljava/lang/Class;)Lsun/invoke/util/Wrapper;

    move-result-object v0

    goto :goto_10

    :cond_e
    sget-object v0, Lsun/invoke/util/Wrapper;->OBJECT:Lsun/invoke/util/Wrapper;

    .line 3170
    .local v0, "btw":Lsun/invoke/util/Wrapper;
    :goto_10
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    .line 3171
    .local v1, "pos":I
    sget-object v2, Ljava/lang/invoke/MethodHandles;->IDENTITY_MHS:[Ljava/lang/invoke/MethodHandle;

    aget-object v2, v2, v1

    .line 3172
    .local v2, "ident":Ljava/lang/invoke/MethodHandle;
    if-nez v2, :cond_28

    .line 3173
    sget-object v3, Ljava/lang/invoke/MethodHandles;->IDENTITY_MHS:[Ljava/lang/invoke/MethodHandle;

    invoke-virtual {v0}, Lsun/invoke/util/Wrapper;->primitiveType()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/invoke/MethodHandles;->makeIdentity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    invoke-static {v3, v1, v4}, Ljava/lang/invoke/MethodHandles;->setCachedMethodHandle([Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    .line 3175
    :cond_28
    invoke-virtual {v2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v3

    if-ne v3, p0, :cond_33

    .line 3176
    return-object v2

    .line 3178
    :cond_33
    nop

    .line 3179
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->makeIdentity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    return-object v3
.end method

.method public static greylist-max-o identity(S)S
    .registers 1
    .param p0, "val"    # S

    .line 3250
    return p0
.end method

.method public static greylist-max-o identity(Z)Z
    .registers 1
    .param p0, "val"    # Z

    .line 3248
    return p0
.end method

.method private static blacklist identityOrVoid(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3204
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_9

    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->zero(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_d

    :cond_9
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->identity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    :goto_d
    return-object v0
.end method

.method public static blacklist initIterator(Ljava/lang/Iterable;)Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Ljava/util/Iterator<",
            "*>;"
        }
    .end annotation

    .line 5926
    .local p0, "it":Ljava/lang/Iterable;, "Ljava/lang/Iterable<*>;"
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public static varargs whitelist test-api insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;
    .registers 9
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "values"    # [Ljava/lang/Object;

    .line 3315
    array-length v0, p2

    .line 3316
    .local v0, "insCount":I
    invoke-static {p0, v0, p1}, Ljava/lang/invoke/MethodHandles;->insertArgumentsChecks(Ljava/lang/invoke/MethodHandle;II)[Ljava/lang/Class;

    move-result-object v1

    .line 3317
    .local v1, "ptypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-nez v0, :cond_8

    .line 3318
    return-object p0

    .line 3323
    :cond_8
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    if-ge v2, v0, :cond_2e

    .line 3324
    add-int v3, p1, v2

    aget-object v3, v1, v3

    .line 3325
    .local v3, "ptype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v3}, Ljava/lang/Class;->isPrimitive()Z

    move-result v4

    if-nez v4, :cond_1f

    .line 3326
    add-int v4, p1, v2

    aget-object v4, v1, v4

    aget-object v5, p2, v2

    invoke-virtual {v4, v5}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    .line 3329
    :cond_1f
    invoke-static {v3}, Lsun/invoke/util/Wrapper;->forPrimitiveType(Ljava/lang/Class;)Lsun/invoke/util/Wrapper;

    move-result-object v4

    aget-object v5, p2, v2

    invoke-virtual {v4, v5, v3}, Lsun/invoke/util/Wrapper;->convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, p2, v2

    .line 3323
    .end local v3    # "ptype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_2e
    nop

    .line 3333
    .end local v2    # "i":I
    new-instance v2, Ljava/lang/invoke/Transformers$InsertArguments;

    invoke-direct {v2, p0, p1, p2}, Ljava/lang/invoke/Transformers$InsertArguments;-><init>(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)V

    return-object v2
.end method

.method private static greylist-max-o insertArgumentsChecks(Ljava/lang/invoke/MethodHandle;II)[Ljava/lang/Class;
    .registers 7
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "insCount"    # I
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "II)[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 3353
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3354
    .local v0, "oldType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    .line 3355
    .local v1, "outargs":I
    sub-int v2, v1, p1

    .line 3356
    .local v2, "inargs":I
    if-ltz v2, :cond_1c

    .line 3358
    if-ltz p2, :cond_15

    if-gt p2, v2, :cond_15

    .line 3360
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->ptypes()[Ljava/lang/Class;

    move-result-object v3

    return-object v3

    .line 3359
    :cond_15
    const-string v3, "no argument type to append"

    invoke-static {v3}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 3357
    :cond_1c
    const-string v3, "too many values to insert"

    invoke-static {v3}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method public static whitelist test-api invoker(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .param p0, "type"    # Ljava/lang/invoke/MethodType;

    .line 2882
    new-instance v0, Ljava/lang/invoke/Transformers$Invoker;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/lang/invoke/Transformers$Invoker;-><init>(Ljava/lang/invoke/MethodType;Z)V

    return-object v0
.end method

.method public static blacklist iterateNext(Ljava/util/Iterator;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 5951
    .local p0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist iteratePredicate(Ljava/util/Iterator;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)Z"
        }
    .end annotation

    .line 5938
    .local p0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public static whitelist test-api iteratedLoop(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 15
    .param p0, "iterator"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "body"    # Ljava/lang/invoke/MethodHandle;

    .line 5548
    invoke-static {p0, p1, p2}, Ljava/lang/invoke/MethodHandles;->iteratedLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/Class;

    move-result-object v0

    .line 5549
    .local v0, "iterableType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 5553
    .local v1, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/invoke/MethodHandles;->getConstantHandle(I)Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    .line 5554
    .local v2, "hasNext":Ljava/lang/invoke/MethodHandle;
    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/invoke/MethodHandles;->getConstantHandle(I)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    .line 5559
    .local v3, "nextRaw":Ljava/lang/invoke/MethodHandle;
    const-class v4, Ljava/util/Iterator;

    const/4 v5, 0x0

    if-nez p0, :cond_2c

    .line 5563
    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/invoke/MethodHandles;->getConstantHandle(I)Ljava/lang/invoke/MethodHandle;

    move-result-object v6

    .line 5564
    .local v6, "startIter":Ljava/lang/invoke/MethodHandle;
    invoke-virtual {v6}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v7

    invoke-virtual {v7, v5, v0}, Ljava/lang/invoke/MethodType;->changeParameterType(ILjava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v7

    .local v7, "iteratorType":Ljava/lang/invoke/MethodType;
    goto :goto_35

    .line 5567
    .end local v6    # "startIter":Ljava/lang/invoke/MethodHandle;
    .end local v7    # "iteratorType":Ljava/lang/invoke/MethodType;
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/invoke/MethodType;->changeReturnType(Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v7

    .line 5568
    .restart local v7    # "iteratorType":Ljava/lang/invoke/MethodType;
    move-object v6, p0

    .line 5570
    .restart local v6    # "startIter":Ljava/lang/invoke/MethodHandle;
    :goto_35
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v8

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x1

    if-ne v1, v9, :cond_40

    move v9, v5

    goto :goto_41

    :cond_40
    move v9, v10

    :goto_41
    invoke-virtual {v8, v9}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v8

    .line 5571
    .local v8, "ttype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v3}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/invoke/MethodType;->changeReturnType(Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v9

    .line 5575
    .local v9, "nextValType":Ljava/lang/invoke/MethodType;
    :try_start_4d
    invoke-virtual {v6, v7}, Ljava/lang/invoke/MethodHandle;->asType(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v11

    move-object v6, v11

    .line 5576
    invoke-virtual {v3, v9}, Ljava/lang/invoke/MethodHandle;->asType(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v11
    :try_end_56
    .catch Ljava/lang/invoke/WrongMethodTypeException; {:try_start_4d .. :try_end_56} :catch_83

    .line 5579
    .local v11, "nextVal":Ljava/lang/invoke/MethodHandle;
    nop

    .line 5582
    .end local v7    # "iteratorType":Ljava/lang/invoke/MethodType;
    .end local v8    # "ttype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v9    # "nextValType":Ljava/lang/invoke/MethodType;
    const/4 v7, 0x0

    .local v7, "retv":Ljava/lang/invoke/MethodHandle;
    move-object v8, p2

    .line 5583
    .local v8, "step":Ljava/lang/invoke/MethodHandle;
    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq v1, v9, :cond_6d

    .line 5585
    invoke-static {v1}, Ljava/lang/invoke/MethodHandles;->identity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v9

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-static {v9, v5, v4}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v7

    .line 5587
    invoke-static {p2, v5, v10}, Ljava/lang/invoke/MethodHandles;->swapArguments(Ljava/lang/invoke/MethodHandle;II)Ljava/lang/invoke/MethodHandle;

    move-result-object v8

    .line 5591
    :cond_6d
    const/4 v4, 0x0

    filled-new-array {v6, v4, v2, v7}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    .line 5592
    .local v4, "iterVar":[Ljava/lang/invoke/MethodHandle;
    invoke-static {v8, v5, v11}, Ljava/lang/invoke/MethodHandles;->filterArgument(Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    filled-new-array {p1, v5}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    .line 5593
    .local v5, "bodyClause":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {v4, v5}, [[Ljava/lang/invoke/MethodHandle;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/invoke/MethodHandles;->loop([[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v9

    return-object v9

    .line 5577
    .end local v4    # "iterVar":[Ljava/lang/invoke/MethodHandle;
    .end local v5    # "bodyClause":[Ljava/lang/invoke/MethodHandle;
    .end local v11    # "nextVal":Ljava/lang/invoke/MethodHandle;
    .local v7, "iteratorType":Ljava/lang/invoke/MethodType;
    .local v8, "ttype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v9    # "nextValType":Ljava/lang/invoke/MethodType;
    :catch_83
    move-exception v4

    .line 5578
    .local v4, "ex":Ljava/lang/invoke/WrongMethodTypeException;
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-direct {v5, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v5
.end method

.method private static blacklist iteratedLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/Class;
    .registers 13
    .param p0, "iterator"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "body"    # Ljava/lang/invoke/MethodHandle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandle;",
            "Ljava/lang/invoke/MethodHandle;",
            "Ljava/lang/invoke/MethodHandle;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 5597
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5598
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 5599
    .local v0, "bodyType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 5600
    .local v1, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v2

    .line 5602
    .local v2, "internalParamList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    sget-object v3, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    if-ne v1, v3, :cond_16

    move v3, v4

    goto :goto_17

    :cond_16
    const/4 v3, 0x1

    .line 5603
    .local v3, "vsize":I
    :goto_17
    const-string v5, "body function"

    if-eqz v3, :cond_27

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-eqz v6, :cond_28

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_28

    :cond_27
    goto :goto_35

    .line 5605
    :cond_28
    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5606
    .local v4, "expected":Ljava/lang/invoke/MethodType;
    invoke-static {v5, v0, v4}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 5607
    .end local v4    # "expected":Ljava/lang/invoke/MethodType;
    :goto_35
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v3, :cond_d9

    .line 5612
    add-int/lit8 v5, v3, 0x1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v2, v5, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v5

    .line 5613
    .local v5, "externalParamList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    const/4 v6, 0x0

    .line 5614
    .local v6, "iterableType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eqz p0, :cond_83

    .line 5617
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_56

    .line 5618
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v5

    .line 5620
    :cond_56
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v7

    .line 5621
    .local v7, "itype":Ljava/lang/invoke/MethodType;
    const-class v8, Ljava/util/Iterator;

    invoke-virtual {v7}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v8

    if-eqz v8, :cond_7c

    .line 5624
    invoke-virtual {v7, v4, v5}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_6d

    .line 5628
    .end local v7    # "itype":Ljava/lang/invoke/MethodType;
    goto :goto_a3

    .line 5625
    .restart local v7    # "itype":Ljava/lang/invoke/MethodType;
    :cond_6d
    invoke-virtual {v7}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5626
    .restart local v4    # "expected":Ljava/lang/invoke/MethodType;
    const-string v8, "iterator parameters"

    invoke-static {v8, v7, v4}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v8

    throw v8

    .line 5622
    .end local v4    # "expected":Ljava/lang/invoke/MethodType;
    :cond_7c
    const-string v4, "iteratedLoop first argument must have Iterator return type"

    invoke-static {v4}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 5629
    .end local v7    # "itype":Ljava/lang/invoke/MethodType;
    :cond_83
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const-class v8, Ljava/lang/Iterable;

    if-eqz v7, :cond_96

    .line 5633
    filled-new-array {v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 5634
    const-class v6, Ljava/lang/Iterable;

    goto :goto_a3

    .line 5639
    :cond_96
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v6, v7

    check-cast v6, Ljava/lang/Class;

    .line 5640
    invoke-virtual {v8, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_c3

    .line 5646
    :goto_a3
    if-eqz p1, :cond_c2

    .line 5647
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v7

    .line 5648
    .local v7, "initType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v7}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v8

    nop

    if-ne v8, v1, :cond_b7

    .line 5649
    invoke-virtual {v7, v4, v5}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v4

    if-eqz v4, :cond_b7

    goto :goto_c2

    .line 5650
    :cond_b7
    const-string v4, "loop initializer"

    invoke-static {v1, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v8

    invoke-static {v4, v7, v8}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 5653
    .end local v7    # "initType":Ljava/lang/invoke/MethodType;
    :cond_c2
    :goto_c2
    return-object v6

    .line 5641
    :cond_c3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "inferred first loop argument must inherit from Iterable: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 5609
    .end local v5    # "externalParamList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    .end local v6    # "iterableType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_d9
    const-class v4, Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5610
    .restart local v4    # "expected":Ljava/lang/invoke/MethodType;
    invoke-static {v5, v0, v4}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5
.end method

.method static synthetic blacklist lambda$fillParameterTypes$17(Ljava/util/List;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "targetParams"    # Ljava/util/List;
    .param p1, "h"    # Ljava/lang/invoke/MethodHandle;

    .line 4805
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    .line 4806
    .local v0, "pc":I
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    .line 4807
    .local v1, "tpsize":I
    if-ge v0, v1, :cond_17

    invoke-interface {p0, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-static {p1, v0, v2}, Ljava/lang/invoke/MethodHandles;->dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    goto :goto_18

    :cond_17
    move-object v2, p1

    :goto_18
    return-object v2
.end method

.method static synthetic blacklist lambda$longestParameterList$10(ILjava/lang/invoke/MethodType;)Z
    .registers 3
    .param p0, "skipSize"    # I
    .param p1, "t"    # Ljava/lang/invoke/MethodType;

    .line 4754
    invoke-virtual {p1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    if-le v0, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static synthetic blacklist lambda$longestParameterList$11(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 4
    .param p0, "p"    # Ljava/util/List;
    .param p1, "q"    # Ljava/util/List;

    .line 4756
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_c

    move-object v0, p0

    goto :goto_d

    :cond_c
    move-object v0, p1

    :goto_d
    return-object v0
.end method

.method static synthetic blacklist lambda$longestParameterList$12(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 4
    .param p0, "p"    # Ljava/util/List;
    .param p1, "q"    # Ljava/util/List;

    .line 4762
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_c

    move-object v0, p0

    goto :goto_d

    :cond_c
    move-object v0, p1

    :goto_d
    return-object v0
.end method

.method static synthetic blacklist lambda$loop$0([Ljava/lang/invoke/MethodHandle;)Z
    .registers 3
    .param p0, "c"    # [Ljava/lang/invoke/MethodHandle;

    .line 4647
    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$loop$1(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;[Ljava/lang/invoke/MethodHandle;)V
    .registers 8
    .param p0, "init"    # Ljava/util/List;
    .param p1, "step"    # Ljava/util/List;
    .param p2, "pred"    # Ljava/util/List;
    .param p3, "fini"    # Ljava/util/List;
    .param p4, "clause"    # [Ljava/lang/invoke/MethodHandle;

    .line 4648
    const/4 v0, 0x0

    aget-object v0, p4, v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4649
    array-length v0, p4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_d

    move-object v0, v1

    goto :goto_f

    :cond_d
    aget-object v0, p4, v2

    :goto_f
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4650
    array-length v0, p4

    const/4 v2, 0x2

    if-gt v0, v2, :cond_18

    move-object v0, v1

    goto :goto_1a

    :cond_18
    aget-object v0, p4, v2

    :goto_1a
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4651
    array-length v0, p4

    const/4 v2, 0x3

    if-gt v0, v2, :cond_22

    goto :goto_24

    :cond_22
    aget-object v1, p4, v2

    :goto_24
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4652
    return-void
.end method

.method static synthetic blacklist lambda$loop$2(Ljava/lang/Class;)Z
    .registers 2
    .param p0, "t"    # Ljava/lang/Class;

    .line 4671
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static synthetic blacklist lambda$loop$3(Ljava/util/List;Ljava/util/List;)Z
    .registers 3
    .param p0, "commonSuffix"    # Ljava/util/List;
    .param p1, "pl"    # Ljava/util/List;

    .line 4716
    invoke-interface {p1, p0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$loop$4(Ljava/util/List;Ljava/util/List;)Z
    .registers 3
    .param p0, "commonParameterSequence"    # Ljava/util/List;
    .param p1, "pl"    # Ljava/util/List;

    .line 4718
    invoke-interface {p1, p0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$loop$5(I)[Ljava/lang/invoke/MethodHandle;
    .registers 2
    .param p0, "x$0"    # I

    .line 4724
    new-array v0, p0, [Ljava/lang/invoke/MethodHandle;

    return-object v0
.end method

.method static synthetic blacklist lambda$loop$6(I)[Ljava/lang/invoke/MethodHandle;
    .registers 2
    .param p0, "x$0"    # I

    .line 4725
    new-array v0, p0, [Ljava/lang/invoke/MethodHandle;

    return-object v0
.end method

.method static synthetic blacklist lambda$loop$7(I)[Ljava/lang/invoke/MethodHandle;
    .registers 2
    .param p0, "x$0"    # I

    .line 4726
    new-array v0, p0, [Ljava/lang/invoke/MethodHandle;

    return-object v0
.end method

.method static synthetic blacklist lambda$loop$8(I)[Ljava/lang/invoke/MethodHandle;
    .registers 2
    .param p0, "x$0"    # I

    .line 4727
    new-array v0, p0, [Ljava/lang/invoke/MethodHandle;

    return-object v0
.end method

.method static synthetic blacklist lambda$loopChecks0$9([Ljava/lang/invoke/MethodHandle;)Z
    .registers 3
    .param p0, "c"    # [Ljava/lang/invoke/MethodHandle;

    .line 4737
    array-length v0, p0

    const/4 v1, 0x4

    if-le v0, v1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static synthetic blacklist lambda$loopChecks1b$13(Ljava/util/List;Ljava/lang/invoke/MethodType;)Z
    .registers 3
    .param p0, "commonSuffix"    # Ljava/util/List;
    .param p1, "t"    # Ljava/lang/invoke/MethodType;

    .line 4773
    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method static synthetic blacklist lambda$loopChecks1cd$14(Ljava/lang/Class;Ljava/lang/Class;)Z
    .registers 3
    .param p0, "loopReturnType"    # Ljava/lang/Class;
    .param p1, "t"    # Ljava/lang/Class;

    .line 4781
    if-eq p1, p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method static synthetic blacklist lambda$loopChecks1cd$15(Ljava/lang/Class;)Z
    .registers 2
    .param p0, "t"    # Ljava/lang/Class;

    .line 4790
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static synthetic blacklist lambda$loopChecks2$16(Ljava/util/List;Ljava/lang/invoke/MethodType;)Z
    .registers 3
    .param p0, "commonParameterSequence"    # Ljava/util/List;
    .param p1, "t"    # Ljava/lang/invoke/MethodType;

    .line 4797
    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static blacklist longestParameterList(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;>;)",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 4761
    .local p0, "lists":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Ljava/lang/Class<*>;>;>;"
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    .line 4762
    .local v0, "empty":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->reduce(Ljava/util/function/BinaryOperator;)Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private static blacklist longestParameterList(Ljava/util/stream/Stream;I)Ljava/util/List;
    .registers 5
    .param p1, "skipSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 4750
    .local p0, "mhs":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/lang/invoke/MethodHandle;>;"
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    .line 4751
    .local v0, "empty":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;-><init>()V

    .line 4753
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda19;

    invoke-direct {v2, p1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda19;-><init>(I)V

    .line 4754
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda7;-><init>()V

    .line 4755
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda20;

    invoke-direct {v2}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda20;-><init>()V

    .line 4756
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->reduce(Ljava/util/function/BinaryOperator;)Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 4757
    .local v1, "longest":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_3f

    move-object v2, v0

    goto :goto_47

    :cond_3f
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v1, p1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    :goto_47
    return-object v2
.end method

.method public static whitelist test-api lookup()Ljava/lang/invoke/MethodHandles$Lookup;
    .registers 2

    .line 99
    new-instance v0, Ljava/lang/invoke/MethodHandles$Lookup;

    invoke-static {}, Lsun/reflect/Reflection;->getCallerClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/invoke/MethodHandles$Lookup;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public static varargs whitelist test-api loop([[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 22
    .param p0, "clauses"    # [[Ljava/lang/invoke/MethodHandle;

    .line 4640
    invoke-static/range {p0 .. p0}, Ljava/lang/invoke/MethodHandles;->loopChecks0([[Ljava/lang/invoke/MethodHandle;)V

    .line 4642
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4643
    .local v0, "init":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4644
    .local v1, "step":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4645
    .local v2, "pred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 4647
    .local v3, "fini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    invoke-static/range {p0 .. p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda4;

    invoke-direct {v5}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0, v1, v2, v3}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda13;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 4654
    nop

    .line 4655
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    .line 4658
    .local v4, "nclauses":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 4659
    .local v5, "iterationVariableTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_37
    if-ge v6, v4, :cond_78

    .line 4660
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/invoke/MethodHandle;

    .line 4661
    .local v7, "in":Ljava/lang/invoke/MethodHandle;
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/invoke/MethodHandle;

    .line 4662
    .local v8, "st":Ljava/lang/invoke/MethodHandle;
    if-nez v7, :cond_4f

    if-nez v8, :cond_4f

    .line 4663
    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_75

    .line 4664
    :cond_4f
    if-eqz v7, :cond_62

    if-eqz v8, :cond_62

    .line 4665
    invoke-static {v6, v7, v8}, Ljava/lang/invoke/MethodHandles;->loopChecks1a(ILjava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    .line 4666
    invoke-virtual {v7}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_75

    .line 4668
    :cond_62
    if-nez v7, :cond_6d

    invoke-virtual {v8}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v9

    :goto_68
    invoke-virtual {v9}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v9

    goto :goto_72

    :cond_6d
    invoke-virtual {v7}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v9

    goto :goto_68

    :goto_72
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4659
    .end local v7    # "in":Ljava/lang/invoke/MethodHandle;
    .end local v8    # "st":Ljava/lang/invoke/MethodHandle;
    :goto_75
    add-int/lit8 v6, v6, 0x1

    goto :goto_37

    :cond_78
    nop

    .line 4671
    .end local v6    # "i":I
    invoke-interface {v5}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda15;

    invoke-direct {v7}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda15;-><init>()V

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v6

    .line 4672
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 4675
    .local v6, "commonPrefix":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v0, v1, v2, v3, v7}, Ljava/lang/invoke/MethodHandles;->buildCommonSuffix(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Ljava/util/List;

    move-result-object v10

    .line 4676
    .local v10, "commonSuffix":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-static {v0, v10}, Ljava/lang/invoke/MethodHandles;->loopChecks1b(Ljava/util/List;Ljava/util/List;)V

    .line 4681
    invoke-interface {v3}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v7

    new-instance v8, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v8}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v7, v8}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v7

    new-instance v8, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;

    invoke-direct {v8}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v7, v8}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v7

    new-instance v8, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda16;

    invoke-direct {v8}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda16;-><init>()V

    .line 4682
    invoke-interface {v7, v8}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v7

    .line 4683
    .local v7, "cstream":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<Ljava/lang/Class<*>;>;"
    invoke-interface {v7}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v8

    sget-object v9, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v8, v9}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljava/lang/Class;

    .line 4684
    .local v9, "loopReturnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v2, v3, v9}, Ljava/lang/invoke/MethodHandles;->loopChecks1cd(Ljava/util/List;Ljava/util/List;Ljava/lang/Class;)V

    .line 4687
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v15, v8

    .line 4688
    .local v15, "commonParameterSequence":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {v15, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 4689
    invoke-static {v1, v2, v3, v15}, Ljava/lang/invoke/MethodHandles;->loopChecks2(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 4692
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_d7
    if-ge v8, v4, :cond_12e

    .line 4693
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Class;

    .line 4694
    .local v11, "t":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_f0

    .line 4695
    invoke-static {v11, v10}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/invoke/MethodHandles;->empty(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v12

    invoke-interface {v0, v8, v12}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 4697
    :cond_f0
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    if-nez v12, :cond_102

    .line 4698
    invoke-static {v11}, Ljava/lang/invoke/MethodHandles;->identityOrVoid(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v12

    invoke-static {v12, v13, v15, v8}, Ljava/lang/invoke/MethodHandles;->dropArgumentsToMatch(Ljava/lang/invoke/MethodHandle;ILjava/util/List;I)Ljava/lang/invoke/MethodHandle;

    move-result-object v12

    invoke-interface {v1, v8, v12}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 4700
    :cond_102
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_11a

    .line 4701
    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v14, 0x1

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-static {v12, v14}, Ljava/lang/invoke/MethodHandles;->constant(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v12

    invoke-static {v12, v13, v15}, Ljava/lang/invoke/MethodHandles;->dropArguments0(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v12

    invoke-interface {v2, v8, v12}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 4703
    :cond_11a
    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_12b

    .line 4704
    invoke-static {v11, v15}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/invoke/MethodHandles;->empty(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v12

    invoke-interface {v3, v8, v12}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 4692
    .end local v11    # "t":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_12b
    add-int/lit8 v8, v8, 0x1

    goto :goto_d7

    :cond_12e
    nop

    .line 4710
    .end local v8    # "i":I
    invoke-static {v0, v10}, Ljava/lang/invoke/MethodHandles;->fillParameterTypes(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/invoke/MethodHandles;->fixArities(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    .line 4711
    .local v8, "finit":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    invoke-static {v1, v15}, Ljava/lang/invoke/MethodHandles;->fillParameterTypes(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/invoke/MethodHandles;->fixArities(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    .line 4712
    .local v11, "fstep":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    invoke-static {v2, v15}, Ljava/lang/invoke/MethodHandles;->fillParameterTypes(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/invoke/MethodHandles;->fixArities(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 4713
    .local v12, "fpred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    invoke-static {v3, v15}, Ljava/lang/invoke/MethodHandles;->fillParameterTypes(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/invoke/MethodHandles;->fixArities(Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    .line 4715
    .local v13, "ffini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    nop

    .line 4717
    nop

    .line 4722
    new-instance v14, Ljava/lang/invoke/Transformers$Loop;

    move-object/from16 v16, v0

    .end local v0    # "init":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local v16, "init":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    new-instance v0, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda9;-><init>()V

    .line 4724
    invoke-interface {v8, v0}, Ljava/util/Collection;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/invoke/MethodHandle;

    move-object/from16 v17, v0

    new-instance v0, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda10;-><init>()V

    .line 4725
    invoke-interface {v11, v0}, Ljava/util/Collection;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/invoke/MethodHandle;

    move-object/from16 v18, v0

    new-instance v0, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda11;-><init>()V

    .line 4726
    invoke-interface {v12, v0}, Ljava/util/Collection;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/invoke/MethodHandle;

    move-object/from16 v19, v0

    new-instance v0, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda12;-><init>()V

    .line 4727
    invoke-interface {v13, v0}, Ljava/util/Collection;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/invoke/MethodHandle;

    move-object/from16 v20, v14

    move-object v14, v0

    move-object v0, v8

    move-object/from16 v8, v20

    move-object/from16 v20, v17

    move-object/from16 v17, v11

    move-object/from16 v11, v20

    move-object/from16 v20, v18

    move-object/from16 v18, v12

    move-object/from16 v12, v20

    move-object/from16 v20, v19

    move-object/from16 v19, v13

    move-object/from16 v13, v20

    .end local v8    # "finit":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .end local v11    # "fstep":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .end local v12    # "fpred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .end local v13    # "ffini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local v0, "finit":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local v17, "fstep":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local v18, "fpred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local v19, "ffini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    invoke-direct/range {v8 .. v14}, Ljava/lang/invoke/Transformers$Loop;-><init>(Ljava/lang/Class;Ljava/util/List;[Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;)V

    .line 4722
    return-object v8
.end method

.method private static blacklist loopChecks0([[Ljava/lang/invoke/MethodHandle;)V
    .registers 3
    .param p0, "clauses"    # [[Ljava/lang/invoke/MethodHandle;

    .line 4731
    if-eqz p0, :cond_32

    array-length v0, p0

    if-eqz v0, :cond_32

    .line 4734
    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 4737
    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_24

    .line 4740
    return-void

    .line 4738
    :cond_24
    const-string v0, "All loop clauses must be represented as MethodHandle arrays with at most 4 elements."

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 4735
    :cond_2b
    const-string v0, "null clauses are not allowed"

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 4732
    :cond_32
    const-string v0, "null or no clauses passed"

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static blacklist loopChecks1a(ILjava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V
    .registers 6
    .param p0, "i"    # I
    .param p1, "in"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "st"    # Ljava/lang/invoke/MethodHandle;

    .line 4743
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_13

    .line 4747
    return-void

    .line 4744
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "clause "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": init and step return types"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 4745
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v2

    .line 4744
    invoke-static {v0, v1, v2}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static blacklist loopChecks1b(Ljava/util/List;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    .line 4772
    .local p0, "init":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p1, "commonSuffix":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda22;

    invoke-direct {v1, p1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda22;-><init>(Ljava/util/List;)V

    .line 4773
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 4777
    return-void

    .line 4774
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "found non-effectively identical init parameter type lists: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (common suffix: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static blacklist loopChecks1cd(Ljava/util/List;Ljava/util/List;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 4780
    .local p0, "pred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p1, "fini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p2, "loopReturnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda16;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda23;

    invoke-direct {v1, p2}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda23;-><init>(Ljava/lang/Class;)V

    .line 4781
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_7a

    .line 4786
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_73

    .line 4789
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda16;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda24;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda24;-><init>()V

    .line 4790
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 4793
    return-void

    .line 4791
    :cond_6c
    const-string v0, "predicates must have boolean return type"

    invoke-static {v0, p0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 4787
    :cond_73
    const-string v0, "no predicate found"

    invoke-static {v0, p0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 4782
    :cond_7a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "found non-identical finalizer return types: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (return type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static blacklist loopChecks2(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/invoke/MethodHandle;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;)V"
        }
    .end annotation

    .line 4796
    .local p0, "step":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p1, "pred":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p2, "fini":Ljava/util/List;, "Ljava/util/List<Ljava/lang/invoke/MethodHandle;>;"
    .local p3, "commonParameterSequence":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/util/List;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const/4 v1, 0x2

    aput-object p2, v0, v1

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda21;

    invoke-direct {v1, p3}, Ljava/lang/invoke/MethodHandles$$ExternalSyntheticLambda21;-><init>(Ljava/util/List;)V

    .line 4797
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 4801
    return-void

    .line 4798
    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "found non-effectively identical parameter type lists:\nstep: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\npred: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nfini: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (common parameter sequence: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private static blacklist makeConstantHandle(I)Ljava/lang/invoke/MethodHandle;
    .registers 7
    .param p0, "idx"    # I

    .line 5994
    :try_start_0
    sget-object v0, Ljava/lang/invoke/MethodHandles$Lookup;->IMPL_LOOKUP:Ljava/lang/invoke/MethodHandles$Lookup;
    :try_end_2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_2} :catch_2d

    .line 5995
    .local v0, "IMPL_LOOKUP":Ljava/lang/invoke/MethodHandles$Lookup;
    const-class v1, Ljava/util/Iterator;

    const-class v2, Ljava/lang/invoke/MethodHandles;

    packed-switch p0, :pswitch_data_7a

    .line 6056
    .end local v0    # "IMPL_LOOKUP":Ljava/lang/invoke/MethodHandles$Lookup;
    nop

    .line 6058
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown function index: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newInternalError(Ljava/lang/String;)Ljava/lang/InternalError;

    move-result-object v0

    throw v0

    .line 6045
    .restart local v0    # "IMPL_LOOKUP":Ljava/lang/invoke/MethodHandles$Lookup;
    :pswitch_20
    :try_start_20
    const-string v3, "iterateNext"

    const-class v4, Ljava/lang/Object;

    .line 6046
    invoke-static {v4, v1}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 6045
    invoke-virtual {v0, v2, v3, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 6054
    .end local v0    # "IMPL_LOOKUP":Ljava/lang/invoke/MethodHandles$Lookup;
    :catch_2d
    move-exception v0

    goto :goto_73

    .line 6039
    .restart local v0    # "IMPL_LOOKUP":Ljava/lang/invoke/MethodHandles$Lookup;
    :pswitch_2f
    const-string v3, "iteratePredicate"

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 6040
    invoke-static {v4, v1}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 6039
    invoke-virtual {v0, v2, v3, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 6033
    :pswitch_3c
    const-string v3, "initIterator"

    const-class v4, Ljava/lang/Iterable;

    .line 6034
    invoke-static {v1, v4}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 6033
    invoke-virtual {v0, v2, v3, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 6027
    :pswitch_49
    const-string v1, "countedLoopStep"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    .line 6028
    invoke-static {v3, v4, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v3

    .line 6027
    invoke-virtual {v0, v2, v1, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    return-object v1

    .line 6021
    :pswitch_5e
    const-string v1, "countedLoopPredicate"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    .line 6022
    invoke-static {v3, v4, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v3

    .line 6021
    invoke-virtual {v0, v2, v1, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1
    :try_end_72
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_20 .. :try_end_72} :catch_2d

    return-object v1

    .line 6054
    .end local v0    # "IMPL_LOOKUP":Ljava/lang/invoke/MethodHandles$Lookup;
    :goto_73
    nop

    .line 6055
    .local v0, "ex":Ljava/lang/ReflectiveOperationException;
    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newInternalError(Ljava/lang/Throwable;)Ljava/lang/InternalError;

    move-result-object v1

    throw v1

    nop

    :pswitch_data_7a
    .packed-switch 0x6
        :pswitch_5e
        :pswitch_49
        :pswitch_3c
        :pswitch_2f
        :pswitch_20
    .end packed-switch
.end method

.method private static blacklist makeIdentity(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3234
    .local p0, "ptype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 3236
    :try_start_6
    invoke-static {p0, p0}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3237
    .local v0, "mt":Ljava/lang/invoke/MethodType;
    sget-object v1, Ljava/lang/invoke/MethodHandles$Lookup;->PUBLIC_LOOKUP:Ljava/lang/invoke/MethodHandles$Lookup;

    const-class v2, Ljava/lang/invoke/MethodHandles;

    const-string v3, "identity"

    invoke-virtual {v1, v2, v3, v0}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1
    :try_end_14
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6 .. :try_end_14} :catch_15
    .catch Ljava/lang/IllegalAccessException; {:try_start_6 .. :try_end_14} :catch_15

    return-object v1

    .line 3238
    .end local v0    # "mt":Ljava/lang/invoke/MethodType;
    :catch_15
    move-exception v0

    .line 3239
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    .line 3242
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :cond_1c
    new-instance v0, Ljava/lang/invoke/Transformers$ReferenceIdentity;

    invoke-direct {v0, p0}, Ljava/lang/invoke/Transformers$ReferenceIdentity;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method private static blacklist makeZero(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3273
    .local p0, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/lang/invoke/Transformers$ZeroValue;

    invoke-direct {v0, p0}, Ljava/lang/invoke/Transformers$ZeroValue;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method private static greylist-max-o methodHandleForVarHandleAccessor(Ljava/lang/invoke/VarHandle$AccessMode;Ljava/lang/invoke/MethodType;Z)Ljava/lang/invoke/MethodHandle;
    .registers 10
    .param p0, "accessMode"    # Ljava/lang/invoke/VarHandle$AccessMode;
    .param p1, "type"    # Ljava/lang/invoke/MethodType;
    .param p2, "isExactInvoker"    # Z

    .line 2889
    const-class v0, Ljava/lang/invoke/VarHandle;

    .line 2892
    .local v0, "refc":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/invoke/VarHandle$AccessMode;->methodName()Ljava/lang/String;

    move-result-object v1

    const-class v2, [Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_10
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_10} :catch_2c

    .line 2895
    .local v1, "method":Ljava/lang/reflect/Method;
    nop

    .line 2896
    const-class v2, Ljava/lang/invoke/VarHandle;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v2

    .line 2897
    .local v2, "methodType":Ljava/lang/invoke/MethodType;
    if-eqz p2, :cond_20

    const/4 v3, 0x7

    goto :goto_21

    .line 2898
    :cond_20
    const/4 v3, 0x6

    :goto_21
    nop

    .line 2899
    .local v3, "kind":I
    new-instance v4, Ljava/lang/invoke/MethodHandleImpl;

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getArtMethod()J

    move-result-wide v5

    invoke-direct {v4, v5, v6, v3, v2}, Ljava/lang/invoke/MethodHandleImpl;-><init>(JILjava/lang/invoke/MethodType;)V

    return-object v4

    .line 2893
    .end local v1    # "method":Ljava/lang/reflect/Method;
    .end local v2    # "methodType":Ljava/lang/invoke/MethodType;
    .end local v3    # "kind":I
    :catch_2c
    move-exception v1

    .line 2894
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    new-instance v2, Ljava/lang/InternalError;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No method for AccessMode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method static blacklist misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;
    .registers 5
    .param p0, "what"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;TT;)",
            "Ljava/lang/RuntimeException;"
        }
    .end annotation

    .line 4243
    .local p1, "t1":Ljava/lang/Object;, "TT;"
    .local p2, "t2":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " must match: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " != "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    return-object v0
.end method

.method private static greylist-max-o permuteArgumentChecks([ILjava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;)Z
    .registers 10
    .param p0, "reorder"    # [I
    .param p1, "newType"    # Ljava/lang/invoke/MethodType;
    .param p2, "oldType"    # Ljava/lang/invoke/MethodType;

    .line 3104
    invoke-virtual {p1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_54

    .line 3107
    array-length v0, p0

    invoke-virtual {p2}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    if-ne v0, v1, :cond_3a

    .line 3108
    invoke-virtual {p1}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    .line 3109
    .local v0, "limit":I
    const/4 v1, 0x0

    .line 3110
    .local v1, "bad":Z
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_17
    array-length v3, p0

    if-ge v2, v3, :cond_36

    .line 3111
    aget v3, p0, v2

    .line 3112
    .local v3, "i":I
    if-ltz v3, :cond_20

    if-lt v3, v0, :cond_21

    :cond_20
    goto :goto_35

    .line 3115
    :cond_21
    invoke-virtual {p1, v3}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v4

    .line 3116
    .local v4, "src":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p2, v2}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v5

    .line 3117
    .local v5, "dst":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-ne v4, v5, :cond_2e

    .line 3110
    .end local v3    # "i":I
    .end local v4    # "src":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v5    # "dst":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 3118
    .restart local v3    # "i":I
    .restart local v4    # "src":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v5    # "dst":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2e
    const-string v6, "parameter types do not match after reorder"

    invoke-static {v6, p2, p1}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 3113
    .end local v4    # "src":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v5    # "dst":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_35
    const/4 v1, 0x1

    .line 3121
    .end local v2    # "j":I
    .end local v3    # "i":I
    :cond_36
    if-nez v1, :cond_3a

    const/4 v2, 0x1

    return v2

    .line 3123
    .end local v0    # "limit":I
    .end local v1    # "bad":Z
    :cond_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bad reorder array: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 3105
    :cond_54
    const-string v0, "return types do not match"

    invoke-static {v0, p2, p1}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public static varargs whitelist test-api permuteArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;[I)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "newType"    # Ljava/lang/invoke/MethodType;
    .param p2, "reorder"    # [I

    .line 3093
    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    move-object p2, v0

    check-cast p2, [I

    .line 3094
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 3095
    .local v0, "oldType":Ljava/lang/invoke/MethodType;
    invoke-static {p2, p1, v0}, Ljava/lang/invoke/MethodHandles;->permuteArgumentChecks([ILjava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;)Z

    .line 3097
    new-instance v1, Ljava/lang/invoke/Transformers$PermuteArguments;

    invoke-direct {v1, p1, p0, p2}, Ljava/lang/invoke/Transformers$PermuteArguments;-><init>(Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;[I)V

    return-object v1
.end method

.method public static whitelist test-api privateLookupIn(Ljava/lang/Class;Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/invoke/MethodHandles$Lookup;
    .registers 5
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/invoke/MethodHandles$Lookup;",
            ")",
            "Ljava/lang/invoke/MethodHandles$Lookup;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 143
    .local p0, "targetClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_29

    .line 145
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_12

    .line 169
    new-instance v0, Ljava/lang/invoke/MethodHandles$Lookup;

    invoke-direct {v0, p0}, Ljava/lang/invoke/MethodHandles$Lookup;-><init>(Ljava/lang/Class;)V

    return-object v0

    .line 146
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is an array class"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " is a primitive class"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api publicLookup()Ljava/lang/invoke/MethodHandles$Lookup;
    .registers 1

    .line 123
    sget-object v0, Ljava/lang/invoke/MethodHandles$Lookup;->PUBLIC_LOOKUP:Ljava/lang/invoke/MethodHandles$Lookup;

    return-object v0
.end method

.method public static whitelist test-api reflectAs(Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;)Ljava/lang/reflect/Member;
    .registers 4
    .param p1, "target"    # Ljava/lang/invoke/MethodHandle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/reflect/Member;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/invoke/MethodHandle;",
            ")TT;"
        }
    .end annotation

    .line 197
    .local p0, "expected":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p1}, Ljava/lang/invoke/MethodHandles;->getMethodHandleImpl(Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandleImpl;

    move-result-object v0

    .line 200
    .local v0, "directTarget":Ljava/lang/invoke/MethodHandleImpl;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodHandleImpl;->getMemberInternal()Ljava/lang/reflect/Member;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Member;

    return-object v1
.end method

.method private static declared-synchronized blacklist setCachedHandle(ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "idx"    # I
    .param p1, "method"    # Ljava/lang/invoke/MethodHandle;

    const-class v0, Ljava/lang/invoke/MethodHandles;

    monitor-enter v0

    .line 5980
    :try_start_3
    sget-object v1, Ljava/lang/invoke/MethodHandles;->HANDLES:[Ljava/lang/invoke/MethodHandle;

    aget-object v1, v1, p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_11

    .line 5981
    .local v1, "prev":Ljava/lang/invoke/MethodHandle;
    if-eqz v1, :cond_b

    .line 5982
    monitor-exit v0

    return-object v1

    .line 5984
    :cond_b
    :try_start_b
    sget-object v2, Ljava/lang/invoke/MethodHandles;->HANDLES:[Ljava/lang/invoke/MethodHandle;

    aput-object p1, v2, p0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_11

    .line 5985
    monitor-exit v0

    return-object p1

    .line 5979
    .end local v1    # "prev":Ljava/lang/invoke/MethodHandle;
    .end local p0    # "idx":I
    .end local p1    # "method":Ljava/lang/invoke/MethodHandle;
    :catchall_11
    move-exception p0

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw p0
.end method

.method private static declared-synchronized blacklist setCachedMethodHandle([Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "cache"    # [Ljava/lang/invoke/MethodHandle;
    .param p1, "pos"    # I
    .param p2, "value"    # Ljava/lang/invoke/MethodHandle;

    const-class v0, Ljava/lang/invoke/MethodHandles;

    monitor-enter v0

    .line 3278
    :try_start_3
    aget-object v1, p0, p1
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_d

    .line 3279
    .local v1, "prev":Ljava/lang/invoke/MethodHandle;
    if-eqz v1, :cond_9

    monitor-exit v0

    return-object v1

    .line 3280
    :cond_9
    :try_start_9
    aput-object p2, p0, p1
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_d

    monitor-exit v0

    return-object p2

    .line 3277
    .end local v1    # "prev":Ljava/lang/invoke/MethodHandle;
    .end local p0    # "cache":[Ljava/lang/invoke/MethodHandle;
    .end local p1    # "pos":I
    .end local p2    # "value":Ljava/lang/invoke/MethodHandle;
    :catchall_d
    move-exception p0

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p0
.end method

.method public static whitelist test-api spreadInvoker(Ljava/lang/invoke/MethodType;I)Ljava/lang/invoke/MethodHandle;
    .registers 5
    .param p0, "type"    # Ljava/lang/invoke/MethodType;
    .param p1, "leadingArgCount"    # I

    .line 2797
    if-ltz p1, :cond_18

    invoke-virtual {p0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    if-gt p1, v0, :cond_18

    .line 2800
    invoke-static {p0}, Ljava/lang/invoke/MethodHandles;->invoker(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 2801
    .local v0, "invoker":Ljava/lang/invoke/MethodHandle;
    invoke-virtual {p0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    sub-int/2addr v1, p1

    .line 2802
    .local v1, "spreadArgCount":I
    const-class v2, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/invoke/MethodHandle;->asSpreader(Ljava/lang/Class;I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 2803
    return-object v0

    .line 2798
    .end local v0    # "invoker":Ljava/lang/invoke/MethodHandle;
    .end local v1    # "spreadArgCount":I
    :cond_18
    const-string v0, "bad argument count"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/invoke/MethodHandleStatics;->newIllegalArgumentException(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method static blacklist swapArguments(Ljava/lang/invoke/MethodHandle;II)Ljava/lang/invoke/MethodHandle;
    .registers 9
    .param p0, "mh"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "i"    # I
    .param p2, "j"    # I

    .line 5658
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v0

    .line 5659
    .local v0, "arity":I
    new-array v1, v0, [I

    .line 5660
    .local v1, "order":[I
    const/4 v2, 0x0

    .local v2, "k":I
    :goto_b
    if-ge v2, v0, :cond_12

    aput v2, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 5661
    .end local v2    # "k":I
    :cond_12
    aput p2, v1, p1

    aput p1, v1, p2

    .line 5662
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/invoke/MethodType;->parameterArray()[Ljava/lang/Class;

    move-result-object v2

    .line 5663
    .local v2, "types":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    aget-object v3, v2, p1

    .local v3, "ti":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    aget-object v4, v2, p2

    aput-object v4, v2, p1

    aput-object v3, v2, p2

    .line 5664
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4, v2}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5665
    .local v4, "swapType":Ljava/lang/invoke/MethodType;
    invoke-static {p0, v4, v1}, Ljava/lang/invoke/MethodHandles;->permuteArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;[I)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    return-object v5
.end method

.method public static varargs whitelist test-api tableSwitch(Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 4
    .param p0, "fallback"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "targets"    # [Ljava/lang/invoke/MethodHandle;

    .line 5858
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5859
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5860
    invoke-virtual {p1}, [Ljava/lang/invoke/MethodHandle;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object p1, v0

    check-cast p1, [Ljava/lang/invoke/MethodHandle;

    .line 5861
    invoke-static {p0, p1}, Ljava/lang/invoke/MethodHandles;->tableSwitchChecks(Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 5864
    .local v0, "type":Ljava/lang/invoke/MethodType;
    new-instance v1, Ljava/lang/invoke/Transformers$TableSwitch;

    invoke-direct {v1, v0, p0, p1}, Ljava/lang/invoke/Transformers$TableSwitch;-><init>(Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;)V

    return-object v1
.end method

.method private static blacklist tableSwitchChecks(Ljava/lang/invoke/MethodHandle;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodType;
    .registers 7
    .param p0, "defaultCase"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "caseActions"    # [Ljava/lang/invoke/MethodHandle;

    .line 5868
    array-length v0, p1

    if-eqz v0, :cond_5f

    .line 5871
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 5873
    .local v0, "expectedType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterCount()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_44

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v2, v3, :cond_44

    .line 5877
    array-length v2, p1

    :goto_18
    if-ge v1, v2, :cond_43

    aget-object v3, p1, v1

    .line 5878
    .local v3, "mh":Ljava/lang/invoke/MethodHandle;
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5879
    invoke-virtual {v3}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v4

    if-ne v4, v0, :cond_28

    .line 5877
    .end local v3    # "mh":Ljava/lang/invoke/MethodHandle;
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 5880
    .restart local v3    # "mh":Ljava/lang/invoke/MethodHandle;
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Case actions must have the same type: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5881
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 5884
    .end local v3    # "mh":Ljava/lang/invoke/MethodHandle;
    :cond_43
    return-object v0

    .line 5874
    :cond_44
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Case actions must have int as leading parameter: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5875
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 5869
    .end local v0    # "expectedType":Ljava/lang/invoke/MethodType;
    :cond_5f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not enough cases: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api throwException(Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 4332
    .local p0, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p1, "exType":Ljava/lang/Class;, "Ljava/lang/Class<+Ljava/lang/Throwable;>;"
    const-class v0, Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 4336
    new-instance v0, Ljava/lang/invoke/Transformers$AlwaysThrow;

    invoke-direct {v0, p0, p1}, Ljava/lang/invoke/Transformers$AlwaysThrow;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    return-object v0

    .line 4333
    :cond_e
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api tryFinally(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 7
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "cleanup"    # Ljava/lang/invoke/MethodHandle;

    .line 5758
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v0

    .line 5759
    .local v0, "targetParamTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 5761
    .local v1, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0, p1}, Ljava/lang/invoke/MethodHandles;->tryFinallyChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    .line 5766
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v1, v2, :cond_19

    const/4 v2, 0x1

    goto :goto_1a

    :cond_19
    const/4 v2, 0x2

    :goto_1a
    const/4 v3, 0x0

    invoke-static {p1, v2, v0, v3}, Ljava/lang/invoke/MethodHandles;->dropArgumentsToMatch(Ljava/lang/invoke/MethodHandle;ILjava/util/List;I)Ljava/lang/invoke/MethodHandle;

    move-result-object p1

    .line 5770
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    const-class v4, Ljava/lang/Throwable;

    invoke-virtual {v2, v3, v4}, Ljava/lang/invoke/MethodType;->changeParameterType(ILjava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/invoke/MethodHandle;->asType(Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object p1

    .line 5775
    new-instance v2, Ljava/lang/invoke/Transformers$TryFinally;

    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->asFixedArity()Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->asFixedArity()Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/lang/invoke/Transformers$TryFinally;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    return-object v2
.end method

.method private static blacklist tryFinallyChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V
    .registers 8
    .param p0, "target"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "cleanup"    # Ljava/lang/invoke/MethodHandle;

    .line 5779
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    .line 5780
    .local v0, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_6a

    .line 5783
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 5784
    .local v1, "cleanupType":Ljava/lang/invoke/MethodType;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ljava/lang/Throwable;

    invoke-virtual {v3, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 5787
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x1

    if-eq v0, v2, :cond_2e

    invoke-virtual {v1, v3}, Ljava/lang/invoke/MethodType;->parameterType(I)Ljava/lang/Class;

    move-result-object v2

    if-ne v2, v0, :cond_2f

    :cond_2e
    goto :goto_3a

    .line 5788
    :cond_2f
    const-string v2, "cleanup second argument and target return type"

    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v3

    invoke-static {v2, v3, v0}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 5792
    :goto_3a
    sget-object v2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v0, v2, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 v3, 0x2

    .line 5793
    .local v3, "cleanupArgIndex":I
    :goto_40
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 5797
    return-void

    .line 5794
    :cond_4f
    nop

    .line 5795
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5794
    const-string v5, "cleanup parameters after (Throwable,result) and target parameter list prefix"

    invoke-static {v5, v2, v4}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 5785
    .end local v3    # "cleanupArgIndex":I
    :cond_5f
    const-string v2, "cleanup first argument and Throwable"

    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v4

    invoke-static {v2, v4, v3}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 5781
    .end local v1    # "cleanupType":Ljava/lang/invoke/MethodType;
    :cond_6a
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "target and return types"

    invoke-static {v2, v1, v0}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static whitelist test-api varHandleExactInvoker(Ljava/lang/invoke/VarHandle$AccessMode;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .param p0, "accessMode"    # Ljava/lang/invoke/VarHandle$AccessMode;
    .param p1, "type"    # Ljava/lang/invoke/MethodType;

    .line 2919
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ljava/lang/invoke/MethodHandles;->methodHandleForVarHandleAccessor(Ljava/lang/invoke/VarHandle$AccessMode;Ljava/lang/invoke/MethodType;Z)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api varHandleInvoker(Ljava/lang/invoke/VarHandle$AccessMode;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;
    .registers 3
    .param p0, "accessMode"    # Ljava/lang/invoke/VarHandle$AccessMode;
    .param p1, "type"    # Ljava/lang/invoke/MethodType;

    .line 2948
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ljava/lang/invoke/MethodHandles;->methodHandleForVarHandleAccessor(Ljava/lang/invoke/VarHandle$AccessMode;Ljava/lang/invoke/MethodType;Z)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api whileLoop(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;
    .registers 7
    .param p0, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pred"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "body"    # Ljava/lang/invoke/MethodHandle;

    .line 4922
    invoke-static {p0, p1, p2}, Ljava/lang/invoke/MethodHandles;->whileLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    .line 4923
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/invoke/MethodHandles;->identityOrVoid(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 4924
    .local v0, "fini":Ljava/lang/invoke/MethodHandle;
    const/4 v1, 0x0

    filled-new-array {v1, v1, p1, v0}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    .line 4925
    .local v1, "checkExit":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {p0, p2}, [Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    .line 4926
    .local v2, "varBody":[Ljava/lang/invoke/MethodHandle;
    filled-new-array {v1, v2}, [[Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/invoke/MethodHandles;->loop([[Ljava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    return-object v3
.end method

.method private static blacklist whileLoopChecks(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V
    .registers 11
    .param p0, "init"    # Ljava/lang/invoke/MethodHandle;
    .param p1, "pred"    # Ljava/lang/invoke/MethodHandle;
    .param p2, "body"    # Ljava/lang/invoke/MethodHandle;

    .line 5033
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5034
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5035
    invoke-virtual {p2}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 5036
    .local v0, "bodyType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v1

    .line 5037
    .local v1, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v2

    .line 5038
    .local v2, "innerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    move-object v3, v2

    .line 5039
    .local v3, "outerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<*>;>;"
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    if-ne v1, v4, :cond_19

    goto :goto_2e

    .line 5041
    :cond_19
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_6e

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_6e

    .line 5046
    const/4 v4, 0x1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v2, v4, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    .line 5048
    :goto_2e
    invoke-virtual {p1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5049
    .local v4, "predType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v4}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    nop

    if-ne v6, v7, :cond_61

    .line 5050
    invoke-virtual {v4, v5, v2}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v6

    if-eqz v6, :cond_61

    .line 5053
    if-eqz p0, :cond_60

    .line 5054
    invoke-virtual {p0}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v6

    .line 5055
    .local v6, "initType":Ljava/lang/invoke/MethodType;
    invoke-virtual {v6}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v7

    nop

    if-ne v7, v1, :cond_55

    .line 5056
    invoke-virtual {v6, v5, v3}, Ljava/lang/invoke/MethodType;->effectivelyIdenticalParameters(ILjava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_55

    goto :goto_60

    .line 5057
    :cond_55
    const-string v5, "loop initializer"

    invoke-static {v1, v3}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v7

    invoke-static {v5, v6, v7}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 5060
    .end local v6    # "initType":Ljava/lang/invoke/MethodType;
    :cond_60
    :goto_60
    return-void

    .line 5051
    :cond_61
    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/invoke/MethodType;

    move-result-object v5

    const-string v6, "loop predicate"

    invoke-static {v6, v4, v5}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 5043
    .end local v4    # "predType":Ljava/lang/invoke/MethodType;
    :cond_6e
    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v4

    .line 5044
    .local v4, "expected":Ljava/lang/invoke/MethodType;
    const-string v5, "body function"

    invoke-static {v5, v0, v4}, Ljava/lang/invoke/MethodHandles;->misMatchedTypes(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5
.end method

.method public static whitelist test-api zero(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3199
    .local p0, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3200
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {p0}, Lsun/invoke/util/Wrapper;->forPrimitiveType(Ljava/lang/Class;)Lsun/invoke/util/Wrapper;

    move-result-object v0

    :goto_d
    invoke-static {v0, p0}, Ljava/lang/invoke/MethodHandles;->zero(Lsun/invoke/util/Wrapper;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_15

    :cond_12
    sget-object v0, Lsun/invoke/util/Wrapper;->OBJECT:Lsun/invoke/util/Wrapper;

    goto :goto_d

    :goto_15
    return-object v0
.end method

.method private static blacklist zero(Lsun/invoke/util/Wrapper;Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;
    .registers 6
    .param p0, "btw"    # Lsun/invoke/util/Wrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lsun/invoke/util/Wrapper;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .line 3257
    .local p1, "rtype":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    .line 3258
    .local v0, "pos":I
    sget-object v1, Ljava/lang/invoke/MethodHandles;->ZERO_MHS:[Ljava/lang/invoke/MethodHandle;

    aget-object v1, v1, v0

    .line 3259
    .local v1, "zero":Ljava/lang/invoke/MethodHandle;
    if-nez v1, :cond_18

    .line 3260
    sget-object v2, Ljava/lang/invoke/MethodHandles;->ZERO_MHS:[Ljava/lang/invoke/MethodHandle;

    invoke-virtual {p0}, Lsun/invoke/util/Wrapper;->primitiveType()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/invoke/MethodHandles;->makeZero(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v3

    invoke-static {v2, v0, v3}, Ljava/lang/invoke/MethodHandles;->setCachedMethodHandle([Ljava/lang/invoke/MethodHandle;ILjava/lang/invoke/MethodHandle;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    .line 3262
    :cond_18
    invoke-virtual {v1}, Ljava/lang/invoke/MethodHandle;->type()Ljava/lang/invoke/MethodType;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/invoke/MethodType;->returnType()Ljava/lang/Class;

    move-result-object v2

    if-ne v2, p1, :cond_23

    .line 3263
    return-object v1

    .line 3264
    :cond_23
    nop

    .line 3265
    invoke-static {p1}, Ljava/lang/invoke/MethodHandles;->makeZero(Ljava/lang/Class;)Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    return-object v2
.end method
