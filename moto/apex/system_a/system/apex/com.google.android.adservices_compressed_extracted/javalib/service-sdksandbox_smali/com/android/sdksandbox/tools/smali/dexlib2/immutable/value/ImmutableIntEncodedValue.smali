.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseIntEncodedValue;
.source "ImmutableIntEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseIntEncodedValue;-><init>()V

    .line 40
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;->value:I

    return-void
.end method


# virtual methods
.method public getValue()I
    .registers 1

    .line 50
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;->value:I

    return p0
.end method
