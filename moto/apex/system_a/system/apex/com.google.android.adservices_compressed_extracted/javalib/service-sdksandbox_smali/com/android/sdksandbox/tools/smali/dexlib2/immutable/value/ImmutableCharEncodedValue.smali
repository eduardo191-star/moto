.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseCharEncodedValue;
.source "ImmutableCharEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:C


# direct methods
.method public constructor <init>(C)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseCharEncodedValue;-><init>()V

    .line 40
    iput-char p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;->value:C

    return-void
.end method


# virtual methods
.method public getValue()C
    .registers 1

    .line 50
    iget-char p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;->value:C

    return p0
.end method
