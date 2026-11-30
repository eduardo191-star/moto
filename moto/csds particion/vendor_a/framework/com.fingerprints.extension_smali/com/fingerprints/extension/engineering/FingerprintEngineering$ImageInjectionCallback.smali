.class public interface abstract Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;
.super Ljava/lang/Object;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ImageInjectionCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    }
.end annotation


# virtual methods
.method public abstract onCancel()V
.end method

.method public abstract onError(Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;)V
.end method

.method public abstract onInject(Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;II)Lcom/fingerprints/extension/engineering/SensorImage;
.end method
