.class public Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;
.super Ljava/lang/Object;
.source "BpfBoolean.java"


# static fields
.field private static final KEY_ZERO:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

.field private static final VALUE_FALSE:Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

.field private static final VALUE_TRUE:Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;


# instance fields
.field private final mMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 40
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->KEY_ZERO:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    .line 41
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;-><init>(Z)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->VALUE_FALSE:Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    .line 42
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;-><init>(Z)V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->VALUE_TRUE:Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 6

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_10

    .line 53
    const-class p2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v0, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    invoke-static {p1, p2, v0}, Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;->getSingleton(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)Landroid/net/connectivity/com/android/net/module/util/SingleWriterBpfMap;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->mMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void

    .line 55
    :cond_10
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-class v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    const/4 v2, 0x0

    invoke-direct {p2, p1, v2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->mMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 109
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->set(Z)V

    return-void
.end method

.method public get()Z
    .registers 2

    .line 78
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->mMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->KEY_ZERO:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    if-eqz p0, :cond_12

    .line 80
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;->val:Z

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public set(Z)V
    .registers 3

    .line 91
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->mMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->KEY_ZERO:Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    if-eqz p1, :cond_9

    sget-object p1, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->VALUE_TRUE:Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    goto :goto_b

    :cond_9
    sget-object p1, Landroid/net/connectivity/com/android/net/module/util/BpfBoolean;->VALUE_FALSE:Landroid/net/connectivity/com/android/net/module/util/Struct$Bool;

    :goto_b
    invoke-interface {p0, v0, p1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    return-void
.end method
