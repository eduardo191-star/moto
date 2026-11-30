.class abstract Lcom/android/permission/jarjar/com/google/protobuf/Android;
.super Ljava/lang/Object;
.source "Android.java"


# static fields
.field private static ASSUME_ANDROID:Z = false

.field private static final IS_ROBOLECTRIC:Z

.field private static final MEMORY_CLASS:Ljava/lang/Class;

.field static assumeLiteRuntime:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    const-string v0, "libcore.io.Memory"

    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/Android;->getClassForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 27
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->ASSUME_ANDROID:Z

    if-nez v0, :cond_16

    const-string v0, "org.robolectric.Robolectric"

    .line 28
    invoke-static {v0}, Lcom/android/permission/jarjar/com/google/protobuf/Android;->getClassForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    sput-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->IS_ROBOLECTRIC:Z

    return-void
.end method

.method private static getClassForName(Ljava/lang/String;)Ljava/lang/Class;
    .registers 1

    .line 43
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    :catchall_5
    const/4 p0, 0x0

    return-object p0
.end method

.method static getMemoryClass()Ljava/lang/Class;
    .registers 1

    .line 37
    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    return-object v0
.end method

.method static isOnAndroidDevice()Z
    .registers 1

    .line 32
    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->ASSUME_ANDROID:Z

    if-nez v0, :cond_f

    sget-object v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    if-eqz v0, :cond_d

    sget-boolean v0, Lcom/android/permission/jarjar/com/google/protobuf/Android;->IS_ROBOLECTRIC:Z

    if-nez v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method
