.class public final Lcom/android/server/art/ArtManagedInstallFileHelper;
.super Ljava/lang/Object;
.source "ArtManagedInstallFileHelper.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;
    }
.end annotation


# static fields
.field private static final FILE_TYPES:Ljava/util/List;

.field private static final SDM_SUFFIXES:Ljava/util/List;

.field public static sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;


# direct methods
.method public static synthetic $r8$lambda$4GsloE4D0z6lPEAdZcSQDAclDts(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 101
    invoke-static {p0, p1}, Lcom/android/server/art/Utils;->replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QeQqt1xXC873dXXRhGG52cBqLu0(Ljava/util/Set;Ljava/lang/String;)Z
    .registers 2

    .line 106
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ci1evwXBM197IQNA2LnSXj_ZHrA(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 85
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$cvVu3P3CPitEvBupTPSHWy_12Mw(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".sdm"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 66
    const-string v0, ".prof"

    const-string v1, ".sdm"

    const-string v2, ".dm"

    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->FILE_TYPES:Ljava/util/List;

    .line 69
    invoke-static {}, Lcom/android/server/art/Utils;->getNativeIsas()Ljava/util/List;

    move-result-object v0

    .line 70
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda0;-><init>()V

    .line 71
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 72
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->SDM_SUFFIXES:Ljava/util/List;

    .line 76
    new-instance v0, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;-><init>()V

    sput-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    return-void
.end method

.method public static filterPathsForApk(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 98
    invoke-static {p0, p1}, Lcom/android/server/art/ArtManagedInstallFileHelper;->maybeFixUpPathsForB460251001(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 99
    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->SDM_SUFFIXES:Ljava/util/List;

    .line 100
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    const-string v1, ".dm"

    .line 102
    invoke-static {p1, v1}, Lcom/android/server/art/Utils;->replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".prof"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 100
    invoke-static {v0, p1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 105
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 106
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda3;-><init>(Ljava/util/Set;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getTargetPathForApk(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 150
    const-string v0, ".dm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 151
    invoke-static {p1, v0}, Lcom/android/server/art/Utils;->replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 153
    :cond_d
    const-string v0, ".prof"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 154
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 156
    :cond_25
    const-string v0, ".sdm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 157
    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->SDM_SUFFIXES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 158
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 159
    invoke-static {p1, v1}, Lcom/android/server/art/Utils;->replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :cond_4a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SDM filename \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' does not contain a valid instruction set name"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AsLog;->w(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 164
    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    invoke-interface {p1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p1

    .line 165
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0, v0}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object p0

    if-eqz p1, :cond_7e

    .line 166
    invoke-interface {p1, p0}, Ljava/nio/file/Path;->resolve(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p0

    :cond_7e
    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 168
    :cond_83
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal ART managed install file path \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static isArtManaged(Ljava/lang/String;)Z
    .registers 3

    .line 85
    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->FILE_TYPES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private static maybeFixUpPathsForB460251001(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 111
    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->needFixupForB460251001()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_6c

    :cond_9
    const/4 v0, 0x0

    .line 116
    :try_start_a
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1
    :try_end_10
    .catch Ljava/nio/file/InvalidPathException; {:try_start_a .. :try_end_10} :catch_6c

    .line 121
    invoke-interface {p1}, Ljava/nio/file/Path;->isAbsolute()Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-interface {p1}, Ljava/nio/file/Path;->normalize()Ljava/nio/file/Path;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/file/Path;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-interface {p1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v0

    if-nez v0, :cond_27

    goto :goto_6c

    .line 124
    :cond_27
    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    invoke-interface {p1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p1

    invoke-interface {p1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->listFiles(Ljava/io/File;)[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_38

    goto :goto_6c

    .line 129
    :cond_38
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 130
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    .line 131
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda5;-><init>()V

    .line 132
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$$ExternalSyntheticLambda6;-><init>()V

    .line 133
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 129
    invoke-static {p0, p1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 134
    invoke-interface {p0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object p0

    .line 135
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    :catch_6c
    :cond_6c
    :goto_6c
    return-object p0
.end method

.method private static validateDmFile(Ljava/lang/String;)Lcom/android/server/art/model/ValidationResult;
    .registers 5

    .line 263
    const-string v0, ".apk"

    invoke-static {p0, v0}, Lcom/android/server/art/Utils;->replaceFileExtension(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 264
    sget-object v1, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    invoke-virtual {v1, v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->exists(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2c

    .line 265
    new-instance v0, Lcom/android/server/art/model/ValidationResult;

    new-array v1, v1, [Ljava/lang/String;

    .line 267
    invoke-static {p0, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 266
    const-string v2, "DM filename \'%s\' does not correspond to any APK"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const-string v3, "FILENAME_MISMATCH"

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 270
    :cond_2c
    new-instance v0, Lcom/android/server/art/model/ValidationResult;

    invoke-direct {v0, p0, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public static validateFiles(Ljava/util/List;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/ValidationResult;",
            ">;"
        }
    .end annotation

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 186
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 187
    const-string v2, ".sdm"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 188
    invoke-static {v1}, Lcom/android/server/art/ArtManagedInstallFileHelper;->validateSdmFile(Ljava/lang/String;)Lcom/android/server/art/model/ValidationResult;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 189
    :cond_25
    const-string v2, ".dm"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 190
    invoke-static {v1}, Lcom/android/server/art/ArtManagedInstallFileHelper;->validateDmFile(Ljava/lang/String;)Lcom/android/server/art/model/ValidationResult;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 191
    :cond_35
    const-string v2, ".prof"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 192
    invoke-static {v1}, Lcom/android/server/art/ArtManagedInstallFileHelper;->validateProfFile(Ljava/lang/String;)Lcom/android/server/art/model/ValidationResult;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 194
    :cond_45
    new-instance v2, Lcom/android/server/art/model/ValidationResult;

    const-string v3, "Path \'%s\' does not represent an ART-managed install file"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    .line 195
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const-string v5, "UNRECOGNIZED_PATH"

    invoke-direct {v2, v1, v4, v5, v3}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 194
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_5b
    return-object v0
.end method

.method private static validateProfFile(Ljava/lang/String;)Lcom/android/server/art/model/ValidationResult;
    .registers 5

    .line 274
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 275
    const-string v2, ".apk"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    sget-object v2, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    invoke-virtual {v2, v0}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->exists(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_22

    .line 281
    :cond_1c
    new-instance v0, Lcom/android/server/art/model/ValidationResult;

    invoke-direct {v0, p0, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 276
    :cond_22
    :goto_22
    new-instance v0, Lcom/android/server/art/model/ValidationResult;

    new-array v1, v1, [Ljava/lang/String;

    .line 278
    invoke-static {p0, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 277
    const-string v2, "Profile filename \'%s\' does not correspond to any APK"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const-string v3, "FILENAME_MISMATCH"

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static validateSdmFile(Ljava/lang/String;)Lcom/android/server/art/model/ValidationResult;
    .registers 7

    .line 205
    sget-object v0, Lcom/android/server/art/ArtManagedInstallFileHelper;->SDM_SUFFIXES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 206
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 207
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v4, v2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_39
    const/4 v0, 0x2

    if-nez v1, :cond_58

    .line 211
    new-instance v1, Lcom/android/server/art/model/ValidationResult;

    new-array v2, v3, [Ljava/lang/String;

    .line 214
    invoke-static {p0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 213
    const-string v3, "Missing or invalid instruction set name in SDM filename \'%s\'"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "INVALID_SDM_INVALID_ISA"

    invoke-direct {v1, p0, v0, v3, v2}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 219
    :cond_58
    sget-object v2, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    invoke-virtual {v2, v1}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->exists(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7c

    .line 220
    new-instance v1, Lcom/android/server/art/model/ValidationResult;

    new-array v2, v3, [Ljava/lang/String;

    .line 222
    invoke-static {p0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 221
    const-string v3, "SDM filename \'%s\' does not correspond to any APK"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "FILENAME_MISMATCH"

    invoke-direct {v1, p0, v0, v3, v2}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 229
    :cond_7c
    :try_start_7c
    sget-object v2, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    const/4 v4, 0x3

    .line 230
    invoke-virtual {v2, v1, v4}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->getVerifiedSigningInfo(Ljava/lang/String;I)Landroid/content/pm/SigningInfo;

    move-result-object v2
    :try_end_83
    .catch Landroid/content/pm/SigningInfoException; {:try_start_7c .. :try_end_83} :catch_dc

    .line 242
    :try_start_83
    sget-object v5, Lcom/android/server/art/ArtManagedInstallFileHelper;->sInjector:Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;

    .line 243
    invoke-virtual {v5, p0, v4}, Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;->getVerifiedSigningInfo(Ljava/lang/String;I)Landroid/content/pm/SigningInfo;

    move-result-object v4
    :try_end_89
    .catch Landroid/content/pm/SigningInfoException; {:try_start_83 .. :try_end_89} :catch_bb

    .line 251
    invoke-virtual {v2, v4}, Landroid/content/pm/SigningInfo;->signersMatchExactly(Landroid/content/pm/SigningInfo;)Z

    move-result v2

    if-nez v2, :cond_b5

    .line 252
    new-instance v2, Lcom/android/server/art/model/ValidationResult;

    new-array v4, v3, [Ljava/lang/String;

    .line 256
    invoke-static {p0, v4}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    invoke-interface {v4}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 254
    const-string v3, "SDM signatures are inconsistent with APK (SDM filename: \'%s\', APK filename: \'%s\')"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "INVALID_SDM_SIGNATURE_MISMATCH"

    invoke-direct {v2, p0, v0, v3, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 259
    :cond_b5
    new-instance v0, Lcom/android/server/art/model/ValidationResult;

    invoke-direct {v0, p0, v3}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;I)V

    return-object v0

    :catch_bb
    move-exception v1

    .line 245
    new-instance v2, Lcom/android/server/art/model/ValidationResult;

    new-array v3, v3, [Ljava/lang/String;

    .line 248
    invoke-static {p0, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v3

    invoke-interface {v3}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/pm/SigningInfoException;->getMessage()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 247
    const-string v3, "Failed to verify SDM signatures for \'%s\': %s"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "INVALID_SDM_BAD_SDM_SIGNATURE"

    invoke-direct {v2, p0, v0, v3, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catch_dc
    move-exception v2

    .line 232
    new-instance v4, Lcom/android/server/art/model/ValidationResult;

    new-array v3, v3, [Ljava/lang/String;

    .line 235
    invoke-static {v1, v3}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {v2}, Landroid/content/pm/SigningInfoException;->getMessage()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 234
    const-string v2, "Failed to verify APK signatures for \'%s\': %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "INVALID_SDM_BAD_APK_SIGNATURE"

    invoke-direct {v4, p0, v0, v2, v1}, Lcom/android/server/art/model/ValidationResult;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v4
.end method
