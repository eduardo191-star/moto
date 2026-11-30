.class public Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseLongEncodedValue;
.source "ImmutableLongEncodedValue.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;


# instance fields
.field protected final value:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    .line 39
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/base/value/BaseLongEncodedValue;-><init>()V

    .line 40
    iput-wide p1, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;->value:J

    return-void
.end method


# virtual methods
.method public getValue()J
    .registers 3

    .line 50
    iget-wide v0, p0, Lcom/android/sdksandbox/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;->value:J

    return-wide v0
.end method
