.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseDoubleEncodedValue;
.source "ImmutableDoubleEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:D


# direct methods
.method public constructor <init>(D)V
    .registers 3

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseDoubleEncodedValue;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;->value:D

    return-void
.end method


# virtual methods
.method public getValue()D
    .registers 3

    .line 50
    iget-wide v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;->value:D

    return-wide v0
.end method
