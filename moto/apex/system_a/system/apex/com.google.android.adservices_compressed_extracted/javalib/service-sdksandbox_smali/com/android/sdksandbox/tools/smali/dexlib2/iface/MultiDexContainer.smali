.class public interface abstract Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer;
.super Ljava/lang/Object;
.source "MultiDexContainer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    }
.end annotation


# virtual methods
.method public abstract getDexEntryNames()Ljava/util/List;
.end method

.method public abstract getEntry(Ljava/lang/String;)Lcom/android/sdksandbox/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
.end method
