.class public interface abstract Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;
.super Ljava/lang/Object;
.source "FieldReference.java"

# interfaces
.implements Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/Reference;
.implements Ljava/lang/Comparable;


# virtual methods
.method public abstract compareTo(Lcom/android/sdksandbox/tools/smali/dexlib2/iface/reference/FieldReference;)I
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getDefiningClass()Ljava/lang/String;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public abstract hashCode()I
.end method
