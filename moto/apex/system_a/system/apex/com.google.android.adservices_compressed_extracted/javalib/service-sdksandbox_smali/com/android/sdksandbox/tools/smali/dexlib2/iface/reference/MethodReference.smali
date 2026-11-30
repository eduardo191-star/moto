.class public interface abstract Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;
.super Ljava/lang/Object;
.source "MethodReference.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;
.implements Ljava/lang/Comparable;


# virtual methods
.method public abstract compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/MethodReference;)I
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getDefiningClass()Ljava/lang/String;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getParameterTypes()Ljava/util/List;
.end method

.method public abstract getReturnType()Ljava/lang/String;
.end method

.method public abstract hashCode()I
.end method
