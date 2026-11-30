.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseShortEncodedValue;
.source "ImmutableShortEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:S


# direct methods
.method public constructor <init>(S)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseShortEncodedValue;-><init>()V

    .line 40
    iput-short p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;->value:S

    return-void
.end method


# virtual methods
.method public getValue()S
    .registers 1

    .line 50
    iget-short p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;->value:S

    return p0
.end method
