.class public interface abstract Lcom/android/server/sdksandbox/verifier/SerialDexLoader$VerificationHandler;
.super Ljava/lang/Object;
.source "SerialDexLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/verifier/SerialDexLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "VerificationHandler"
.end annotation


# virtual methods
.method public abstract onVerificationCompleteForPackage(Z)V
.end method

.method public abstract onVerificationErrorForPackage(Ljava/lang/Exception;)V
.end method

.method public abstract verify(Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;)Z
.end method
