.class public final Ljava/lang/invoke/LambdaMetafactory;
.super Ljava/lang/Object;
.source "LambdaMetafactory.java"


# static fields
.field private static final blacklist EMPTY_CLASS_ARRAY:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static final blacklist EMPTY_MT_ARRAY:[Ljava/lang/invoke/MethodType;

.field public static final blacklist FLAG_BRIDGES:I = 0x4

.field public static final blacklist FLAG_MARKERS:I = 0x2

.field public static final blacklist FLAG_SERIALIZABLE:I = 0x1


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 254
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    sput-object v1, Ljava/lang/invoke/LambdaMetafactory;->EMPTY_CLASS_ARRAY:[Ljava/lang/Class;

    .line 255
    new-array v0, v0, [Ljava/lang/invoke/MethodType;

    sput-object v0, Ljava/lang/invoke/LambdaMetafactory;->EMPTY_MT_ARRAY:[Ljava/lang/invoke/MethodType;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs blacklist altMetafactory(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite;
    .registers 5
    .param p0, "caller"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p1, "interfaceMethodName"    # Ljava/lang/String;
    .param p2, "factoryType"    # Ljava/lang/invoke/MethodType;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/invoke/LambdaConversionException;
        }
    .end annotation

    .line 544
    const/4 v0, 0x0

    return-object v0
.end method

.method private static blacklist extractArg([Ljava/lang/Object;ILjava/lang/Class;)Ljava/lang/Object;
    .registers 6
    .param p0, "args"    # [Ljava/lang/Object;
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 548
    .local p2, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    array-length v0, p0

    if-ge p1, v0, :cond_1c

    .line 551
    aget-object v0, p0, p1

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 552
    .local v0, "result":Ljava/lang/Object;
    invoke-virtual {p2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 555
    invoke-virtual {p2, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 553
    :cond_14
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "argument has wrong type"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 549
    .end local v0    # "result":Ljava/lang/Object;
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "missing argument"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist extractArgs([Ljava/lang/Object;ILjava/lang/Class;I)[Ljava/lang/Object;
    .registers 7
    .param p0, "args"    # [Ljava/lang/Object;
    .param p1, "index"    # I
    .param p3, "count"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/Class<",
            "TT;>;I)[TT;"
        }
    .end annotation

    .line 560
    .local p2, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p2, p3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 561
    .local v0, "result":[Ljava/lang/Object;, "[TT;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, p3, :cond_14

    .line 562
    add-int v2, p1, v1

    invoke-static {p0, v2, p2}, Ljava/lang/invoke/LambdaMetafactory;->extractArg([Ljava/lang/Object;ILjava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    .line 561
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_14
    nop

    .line 564
    .end local v1    # "i":I
    return-object v0
.end method

.method public static blacklist metafactory(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodType;Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;
    .registers 7
    .param p0, "caller"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p1, "interfaceMethodName"    # Ljava/lang/String;
    .param p2, "factoryType"    # Ljava/lang/invoke/MethodType;
    .param p3, "interfaceMethodType"    # Ljava/lang/invoke/MethodType;
    .param p4, "implementation"    # Ljava/lang/invoke/MethodHandle;
    .param p5, "dynamicMethodType"    # Ljava/lang/invoke/MethodType;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/invoke/LambdaConversionException;
        }
    .end annotation

    .line 345
    const/4 v0, 0x0

    return-object v0
.end method
