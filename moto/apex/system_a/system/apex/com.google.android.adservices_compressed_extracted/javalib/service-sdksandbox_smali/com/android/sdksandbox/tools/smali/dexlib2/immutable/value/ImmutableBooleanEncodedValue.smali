.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseBooleanEncodedValue;
.source "ImmutableBooleanEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# static fields
.field public static final FALSE_VALUE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

.field public static final TRUE_VALUE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;


# instance fields
.field protected final value:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 37
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;-><init>(Z)V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->TRUE_VALUE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    .line 38
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;-><init>(Z)V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->FALSE_VALUE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    return-void
.end method

.method private constructor <init>(Z)V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseBooleanEncodedValue;-><init>()V

    .line 43
    iput-boolean p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->value:Z

    return-void
.end method

.method public static forBoolean(Z)Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;
    .registers 1

    if-eqz p0, :cond_5

    .line 47
    sget-object p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->TRUE_VALUE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    return-object p0

    :cond_5
    sget-object p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->FALSE_VALUE:Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    return-object p0
.end method


# virtual methods
.method public getValue()Z
    .registers 1

    .line 54
    iget-boolean p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->value:Z

    return p0
.end method
