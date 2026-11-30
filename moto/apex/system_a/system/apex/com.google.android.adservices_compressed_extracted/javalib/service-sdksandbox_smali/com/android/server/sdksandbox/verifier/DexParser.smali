.class public interface abstract Lcom/android/server/sdksandbox/verifier/DexParser;
.super Ljava/lang/Object;
.source "DexParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/verifier/DexParser$DexEntry;
    }
.end annotation


# virtual methods
.method public abstract getDexFilePaths(Ljava/io/File;)Ljava/util/List;
.end method

.method public abstract loadDexSymbols(Ljava/io/File;Ljava/lang/String;Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;)V
.end method
