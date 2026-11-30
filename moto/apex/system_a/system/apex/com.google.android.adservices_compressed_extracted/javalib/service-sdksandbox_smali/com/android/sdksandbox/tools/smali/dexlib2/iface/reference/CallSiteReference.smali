.class public interface abstract Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/CallSiteReference;
.super Ljava/lang/Object;
.source "CallSiteReference.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;


# virtual methods
.method public abstract getExtraArguments()Ljava/util/List;
.end method

.method public abstract getMethodHandle()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodHandleReference;
.end method

.method public abstract getMethodName()Ljava/lang/String;
.end method

.method public abstract getMethodProto()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodProtoReference;
.end method

.method public abstract getName()Ljava/lang/String;
.end method
