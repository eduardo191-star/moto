.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseByteEncodedValue;
.source "ImmutableByteEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:B


# direct methods
.method public constructor <init>(B)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseByteEncodedValue;-><init>()V

    .line 40
    iput-byte p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;->value:B

    return-void
.end method


# virtual methods
.method public getValue()B
    .registers 1

    .line 50
    iget-byte p0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;->value:B

    return p0
.end method
