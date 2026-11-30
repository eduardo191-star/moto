.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseFloatEncodedValue;
.source "ImmutableFloatEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:F


# direct methods
.method public constructor <init>(F)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseFloatEncodedValue;-><init>()V

    .line 40
    iput p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;->value:F

    return-void
.end method


# virtual methods
.method public getValue()F
    .registers 1

    .line 50
    iget p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;->value:F

    return p0
.end method
