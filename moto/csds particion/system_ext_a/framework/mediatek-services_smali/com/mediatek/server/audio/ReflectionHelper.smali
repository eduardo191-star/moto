.class Lcom/mediatek/server/audio/ReflectionHelper;
.super Ljava/lang/Object;
.source "ReflectionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/audio/ReflectionHelper$Result;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static sFailure:Lcom/mediatek/server/audio/ReflectionHelper$Result;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AS."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-class v1, Lcom/mediatek/server/audio/ReflectionHelper;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    .line 52
    new-instance v0, Lcom/mediatek/server/audio/ReflectionHelper$Result;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper$Result;-><init>(ZLjava/lang/Object;)V

    sput-object v0, Lcom/mediatek/server/audio/ReflectionHelper;->sFailure:Lcom/mediatek/server/audio/ReflectionHelper$Result;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs callMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Lcom/mediatek/server/audio/ReflectionHelper$Result;
    .registers 11
    .param p0, "classPackage"    # Ljava/lang/String;
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "params"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 293
    const/4 v0, 0x0

    .line 296
    .local v0, "t":Ljava/lang/Throwable;
    if-eqz p0, :cond_15

    .line 297
    :try_start_3
    new-instance v1, Ldalvik/system/PathClassLoader;

    const-class v2, Lcom/mediatek/server/audio/ReflectionHelper;

    .line 298
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 299
    .local v1, "loader":Ldalvik/system/PathClassLoader;
    const/4 v2, 0x0

    invoke-static {p1, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    move-object v1, v2

    .line 300
    .local v1, "clazz":Ljava/lang/Class;
    goto :goto_19

    .line 301
    .end local v1    # "clazz":Ljava/lang/Class;
    :cond_15
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 303
    .restart local v1    # "clazz":Ljava/lang/Class;
    :goto_19
    array-length v2, p3

    new-array v2, v2, [Ljava/lang/Class;

    .line 304
    .local v2, "paramTypes":[Ljava/lang/Class;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d
    array-length v4, p3

    if-ge v3, v4, :cond_2b

    .line 305
    aget-object v4, p3, v3

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v2, v3

    .line 304
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 307
    .end local v3    # "i":I
    :cond_2b
    invoke-virtual {v1, p2, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 308
    .local v3, "method":Ljava/lang/reflect/Method;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 309
    const/4 v5, 0x0

    invoke-virtual {v3, v5, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 310
    .local v5, "ret":Ljava/lang/Object;
    new-instance v6, Lcom/mediatek/server/audio/ReflectionHelper$Result;

    invoke-direct {v6, v4, v5}, Lcom/mediatek/server/audio/ReflectionHelper$Result;-><init>(ZLjava/lang/Object;)V
    :try_end_3d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3d} :catch_68
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3 .. :try_end_3d} :catch_44
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_3d} :catch_41
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3d} :catch_3e

    return-object v6

    .line 320
    .end local v1    # "clazz":Ljava/lang/Class;
    .end local v2    # "paramTypes":[Ljava/lang/Class;
    .end local v3    # "method":Ljava/lang/reflect/Method;
    .end local v5    # "ret":Ljava/lang/Object;
    :catch_3e
    move-exception v1

    .line 321
    .local v1, "e":Ljava/lang/IllegalAccessException;
    move-object v0, v1

    goto :goto_6b

    .line 318
    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    :catch_41
    move-exception v1

    .line 319
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    move-object v0, v1

    .end local v1    # "e":Ljava/lang/NoSuchMethodException;
    goto :goto_6a

    .line 313
    :catch_44
    move-exception v1

    .line 314
    .local v1, "e":Ljava/lang/reflect/InvocationTargetException;
    sget-object v2, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[callMethod]Exception occurred to the invoke of throw it className="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "methodName"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    throw v1

    .line 311
    .end local v1    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_68
    move-exception v1

    .line 312
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    move-object v0, v1

    .line 322
    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    :goto_6a
    nop

    .line 323
    :goto_6b
    sget-object v1, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[callMethod]Failed to call className="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", methodName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    sget-object v1, Lcom/mediatek/server/audio/ReflectionHelper;->sFailure:Lcom/mediatek/server/audio/ReflectionHelper$Result;

    return-object v1
.end method

.method public static varargs callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .param p0, "method"    # Ljava/lang/reflect/Method;
    .param p1, "object"    # Ljava/lang/Object;
    .param p2, "params"    # [Ljava/lang/Object;

    .line 224
    const/4 v0, 0x0

    .line 225
    .local v0, "ret":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 226
    .local v1, "success":Z
    const/4 v2, 0x0

    .line 227
    .local v2, "t":Ljava/lang/Throwable;
    if-eqz p0, :cond_43

    if-nez p1, :cond_8

    goto :goto_43

    .line 232
    :cond_8
    if-eqz p0, :cond_42

    .line 234
    :try_start_a
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_e} :catch_17
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_e} :catch_14
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_e} :catch_11

    move-object v0, v3

    .line 235
    const/4 v1, 0x1

    .line 242
    :goto_10
    goto :goto_1a

    .line 240
    :catch_11
    move-exception v3

    .line 241
    .local v3, "e":Ljava/lang/reflect/InvocationTargetException;
    move-object v2, v3

    goto :goto_1a

    .line 238
    .end local v3    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_14
    move-exception v3

    .line 239
    .local v3, "e":Ljava/lang/IllegalAccessException;
    move-object v2, v3

    .end local v3    # "e":Ljava/lang/IllegalAccessException;
    goto :goto_10

    .line 236
    :catch_17
    move-exception v3

    .line 237
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    move-object v2, v3

    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_10

    .line 243
    :goto_1a
    if-nez v1, :cond_42

    .line 244
    sget-object v3, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to callMethod:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ret="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    :cond_42
    return-object v0

    .line 228
    :cond_43
    :goto_43
    sget-object v3, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getField, failed  method="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "object="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    return-object v0
.end method

.method public static callSetBoolean(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 9
    .param p0, "fieldName"    # Ljava/lang/reflect/Field;
    .param p1, "object"    # Ljava/lang/Object;
    .param p2, "status"    # Ljava/lang/Boolean;

    .line 253
    const/4 v0, 0x0

    .line 254
    .local v0, "ret":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 255
    .local v1, "success":Z
    const/4 v2, 0x0

    .line 256
    .local v2, "t":Ljava/lang/Throwable;
    if-eqz p0, :cond_4e

    if-nez p1, :cond_8

    goto :goto_4e

    .line 261
    :cond_8
    if-eqz p0, :cond_4d

    .line 263
    :try_start_a
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 264
    new-instance v3, Ljava/lang/Boolean;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {p0, p1, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    goto :goto_2b

    .line 266
    :cond_1e
    new-instance v3, Ljava/lang/Boolean;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {p0, p1, v3}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_2b} :catch_30
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_2b} :catch_2d

    .line 268
    :goto_2b
    const/4 v1, 0x1

    goto :goto_32

    .line 271
    :catch_2d
    move-exception v3

    .line 272
    .local v3, "e":Ljava/lang/IllegalAccessException;
    move-object v2, v3

    goto :goto_33

    .line 269
    .end local v3    # "e":Ljava/lang/IllegalAccessException;
    :catch_30
    move-exception v3

    .line 270
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    move-object v2, v3

    .line 273
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    :goto_32
    nop

    .line 274
    :goto_33
    if-nez v1, :cond_4d

    .line 275
    sget-object v3, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to callSetBoolean:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    :cond_4d
    return-void

    .line 257
    :cond_4e
    :goto_4e
    sget-object v3, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "callSetBoolean, failed  fieldName="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "object="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    return-void
.end method

.method public static varargs callStaticMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Lcom/mediatek/server/audio/ReflectionHelper$Result;
    .registers 5
    .param p0, "classPackage"    # Ljava/lang/String;
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "params"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 340
    invoke-static {p0, p1, p2, p3}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Lcom/mediatek/server/audio/ReflectionHelper$Result;

    move-result-object v0

    return-object v0
.end method

.method public static getDeclaredMethod(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I
    .registers 8
    .param p1, "instance"    # Ljava/lang/Object;
    .param p2, "methodName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 368
    .local p0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    :try_start_1
    new-array v1, v0, [Ljava/lang/Class;

    .line 369
    .local v1, "paraClass":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual {p0, p2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 370
    .local v2, "method":Ljava/lang/reflect/Method;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 371
    new-array v0, v0, [Ljava/lang/Object;

    .line 372
    .local v0, "noObject":[Ljava/lang/Object;
    invoke-virtual {v2, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 373
    .local v3, "value":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4
    :try_end_1d
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1d} :catch_28
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1d} :catch_23
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1d} :catch_1e

    return v4

    .line 378
    .end local v0    # "noObject":[Ljava/lang/Object;
    .end local v1    # "paraClass":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v2    # "method":Ljava/lang/reflect/Method;
    .end local v3    # "value":Ljava/lang/Object;
    :catch_1e
    move-exception v0

    .line 379
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_2d

    .line 376
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_23
    move-exception v0

    .line 377
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    goto :goto_2c

    .line 374
    :catch_28
    move-exception v0

    .line 375
    .local v0, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 380
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :goto_2c
    nop

    .line 381
    :goto_2d
    const/4 v0, -0x1

    return v0
.end method

.method public static varargs getField(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Field;
    .registers 9
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "params"    # [Ljava/lang/Class;

    .line 98
    const/4 v0, 0x0

    .line 99
    .local v0, "success":Z
    const/4 v1, 0x0

    .line 100
    .local v1, "t":Ljava/lang/Throwable;
    const/4 v2, 0x0

    .line 101
    .local v2, "retField":Ljava/lang/reflect/Field;
    if-eqz p0, :cond_42

    if-nez p1, :cond_8

    goto :goto_42

    .line 108
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    move-object v2, v3

    .line 109
    if-eqz v2, :cond_17

    .line 110
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_17
    .catch Ljava/lang/NoSuchFieldException; {:try_start_8 .. :try_end_17} :catch_19

    .line 112
    :cond_17
    const/4 v0, 0x1

    .line 115
    goto :goto_1d

    .line 113
    :catch_19
    move-exception v3

    .line 114
    .local v3, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v3}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .line 116
    .end local v3    # "e":Ljava/lang/NoSuchFieldException;
    :goto_1d
    if-nez v0, :cond_41

    .line 117
    sget-object v3, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getField, failed Obj="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", fieldName="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_41
    return-object v2

    .line 102
    :cond_42
    :goto_42
    sget-object v3, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getField, failed  obj="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", methodName="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-object v2
.end method

.method public static varargs getFieldIntValue(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)I
    .registers 10
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "params"    # [Ljava/lang/Class;

    .line 126
    const/4 v0, 0x0

    .line 127
    .local v0, "success":Z
    const/4 v1, 0x0

    .line 128
    .local v1, "t":Ljava/lang/Throwable;
    const/4 v2, -0x1

    .line 129
    .local v2, "retValue":I
    const/4 v3, 0x0

    .line 130
    .local v3, "retField":Ljava/lang/reflect/Field;
    if-eqz p0, :cond_51

    if-nez p1, :cond_9

    goto :goto_51

    .line 137
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    move-object v3, v4

    .line 139
    if-eqz v3, :cond_1d

    .line 140
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 141
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldException; {:try_start_9 .. :try_end_1c} :catch_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_1c} :catch_22
    .catch Ljava/lang/IllegalAccessException; {:try_start_9 .. :try_end_1c} :catch_1f

    move v2, v4

    .line 143
    :cond_1d
    const/4 v0, 0x1

    goto :goto_27

    .line 148
    :catch_1f
    move-exception v4

    .line 149
    .local v4, "e":Ljava/lang/IllegalAccessException;
    move-object v1, v4

    goto :goto_28

    .line 146
    .end local v4    # "e":Ljava/lang/IllegalAccessException;
    :catch_22
    move-exception v4

    .line 147
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    move-object v1, v4

    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_27

    .line 144
    :catch_25
    move-exception v4

    .line 145
    .local v4, "e":Ljava/lang/NoSuchFieldException;
    move-object v1, v4

    .line 150
    .end local v4    # "e":Ljava/lang/NoSuchFieldException;
    :goto_27
    nop

    .line 151
    :goto_28
    if-nez v0, :cond_50

    .line 152
    sget-object v4, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getFieldValue, failed Obj="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", fieldName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_50
    return v2

    .line 131
    :cond_51
    :goto_51
    sget-object v4, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getField, failed  obj="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", methodName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    return v2
.end method

.method public static varargs getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;
    .registers 10
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "params"    # [Ljava/lang/Class;

    .line 161
    const/4 v0, 0x0

    .line 162
    .local v0, "retField":Ljava/lang/reflect/Field;
    const/4 v1, 0x0

    .line 163
    .local v1, "retFieldObj":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 164
    .local v2, "success":Z
    const/4 v3, 0x0

    .line 165
    .local v3, "t":Ljava/lang/Throwable;
    if-eqz p0, :cond_4e

    if-nez p1, :cond_9

    goto :goto_4e

    .line 171
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    move-object v0, v4

    .line 172
    if-eqz v0, :cond_18

    .line 173
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 175
    :cond_18
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldException; {:try_start_9 .. :try_end_1c} :catch_24
    .catch Ljava/lang/IllegalAccessException; {:try_start_9 .. :try_end_1c} :catch_1f

    move-object v1, v4

    .line 176
    const/4 v2, 0x1

    goto :goto_28

    .line 179
    :catch_1f
    move-exception v4

    .line 180
    .local v4, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v4}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_29

    .line 177
    .end local v4    # "e":Ljava/lang/IllegalAccessException;
    :catch_24
    move-exception v4

    .line 178
    .local v4, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v4}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .line 181
    .end local v4    # "e":Ljava/lang/NoSuchFieldException;
    :goto_28
    nop

    .line 182
    :goto_29
    if-nez v2, :cond_4d

    .line 183
    sget-object v4, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getFieldObject, failed Obj="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "fieldName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :cond_4d
    return-object v1

    .line 166
    :cond_4e
    :goto_4e
    sget-object v4, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getField, failed  Obj="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return-object v1
.end method

.method public static varargs getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .param p0, "cls"    # Ljava/lang/Class;
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "params"    # [Ljava/lang/Class;

    .line 56
    const/4 v0, 0x0

    .line 58
    .local v0, "retMethod":Ljava/lang/reflect/Method;
    :try_start_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    move-object v0, v1

    .line 59
    if-eqz v0, :cond_c

    .line 60
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_c} :catch_d

    .line 64
    :cond_c
    goto :goto_11

    .line 62
    :catch_d
    move-exception v1

    .line 63
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v1}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 65
    .end local v1    # "e":Ljava/lang/NoSuchMethodException;
    :goto_11
    return-object v0
.end method

.method public static varargs getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 10
    .param p0, "obj"    # Ljava/lang/Object;
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "params"    # [Ljava/lang/Class;

    .line 70
    const/4 v0, 0x0

    .line 71
    .local v0, "success":Z
    const/4 v1, 0x0

    .line 72
    .local v1, "t":Ljava/lang/Throwable;
    const/4 v2, 0x0

    .line 73
    .local v2, "retMethod":Ljava/lang/reflect/Method;
    const-string v3, ", methodName="

    const-string v4, "getMethod, failed  Obj="

    if-eqz p0, :cond_42

    if-nez p1, :cond_c

    goto :goto_42

    .line 80
    :cond_c
    :try_start_c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    move-object v2, v5

    .line 81
    if-eqz v2, :cond_1b

    .line 82
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_1b
    .catch Ljava/lang/NoSuchMethodException; {:try_start_c .. :try_end_1b} :catch_1d

    .line 84
    :cond_1b
    const/4 v0, 0x1

    .line 87
    goto :goto_21

    .line 85
    :catch_1d
    move-exception v5

    .line 86
    .local v5, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v5}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 88
    .end local v5    # "e":Ljava/lang/NoSuchMethodException;
    :goto_21
    if-nez v0, :cond_41

    .line 89
    sget-object v5, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :cond_41
    return-object v2

    .line 74
    :cond_42
    :goto_42
    sget-object v5, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-object v2
.end method

.method public static getNonPublicField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 356
    .local p0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 358
    .local v0, "field":Ljava/lang/reflect/Field;
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    move-object v0, v1

    .line 359
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_a} :catch_b

    .line 362
    goto :goto_f

    .line 360
    :catch_b
    move-exception v1

    .line 361
    .local v1, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {v1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    .line 363
    .end local v1    # "e":Ljava/lang/NoSuchFieldException;
    :goto_f
    return-object v0
.end method

.method public static replaceStaticField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 8
    .param p0, "className"    # Ljava/lang/String;
    .param p1, "fieldName"    # Ljava/lang/String;
    .param p2, "newInstance"    # Ljava/lang/Object;

    .line 199
    const/4 v0, 0x0

    .line 200
    .local v0, "success":Z
    const/4 v1, 0x0

    .line 202
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 203
    .local v2, "clazz":Ljava/lang/Class;
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 204
    .local v3, "field":Ljava/lang/reflect/Field;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 205
    const/4 v4, 0x0

    invoke-virtual {v3, v4, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_12
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_12} :catch_1a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_12} :catch_17
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_12} :catch_14

    .line 206
    const/4 v0, 0x1

    .end local v2    # "clazz":Ljava/lang/Class;
    .end local v3    # "field":Ljava/lang/reflect/Field;
    goto :goto_1c

    .line 211
    :catch_14
    move-exception v2

    .line 212
    .local v2, "e":Ljava/lang/IllegalAccessException;
    move-object v1, v2

    goto :goto_1d

    .line 209
    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    :catch_17
    move-exception v2

    .line 210
    .local v2, "e":Ljava/lang/NoSuchFieldException;
    move-object v1, v2

    .end local v2    # "e":Ljava/lang/NoSuchFieldException;
    goto :goto_1c

    .line 207
    :catch_1a
    move-exception v2

    .line 208
    .local v2, "e":Ljava/lang/ClassNotFoundException;
    move-object v1, v2

    .line 213
    .end local v2    # "e":Ljava/lang/ClassNotFoundException;
    :goto_1c
    nop

    .line 214
    :goto_1d
    if-nez v0, :cond_4b

    .line 215
    sget-object v2, Lcom/mediatek/server/audio/ReflectionHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to replace static field for className="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "fieldName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",newInstance="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    :cond_4b
    return-void
.end method
