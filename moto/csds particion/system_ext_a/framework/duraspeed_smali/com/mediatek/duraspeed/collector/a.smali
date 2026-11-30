.class public Lcom/mediatek/duraspeed/collector/a;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private b:Lcom/android/server/alarm/AlarmManagerService;

.field private c:Ljava/lang/reflect/Field;

.field private d:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 5
    .line 6
    return-void
.end method

.method private j()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/a;->c:Ljava/lang/reflect/Field;

    .line 7
    .line 8
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/a;->b:Lcom/android/server/alarm/AlarmManagerService;

    .line 9
    .line 10
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Lcom/android/server/alarm/AlarmStore;

    .line 15
    .line 16
    if-eqz v1, :cond_60

    .line 17
    .line 18
    :try_start_11
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/a;->d:Ljava/lang/reflect/Method;

    .line 19
    .line 20
    const/4 v3, 0x0

    .line 21
    new-array v4, v3, [Ljava/lang/Object;

    .line 22
    .line 23
    invoke-static {v2, v1, v4}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    check-cast v1, Ljava/util/ArrayList;

    .line 28
    .line 29
    if-eqz v1, :cond_60

    .line 30
    .line 31
    :goto_1e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    if-ge v3, v2, :cond_60

    .line 36
    .line 37
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    check-cast v2, Lcom/android/server/alarm/Alarm;

    .line 42
    .line 43
    iget-object v4, v2, Lcom/android/server/alarm/Alarm;->packageName:Ljava/lang/String;

    .line 44
    .line 45
    const-string v5, "android"

    .line 46
    .line 47
    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    if-eqz v5, :cond_35

    .line 52
    .line 53
    goto :goto_45

    .line 54
    :cond_35
    iget-object v2, v2, Lcom/android/server/alarm/Alarm;->alarmClock:Landroid/app/AlarmManager$AlarmClockInfo;

    .line 55
    .line 56
    if-eqz v2, :cond_45

    .line 57
    .line 58
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-nez v2, :cond_45

    .line 63
    .line 64
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_42} :catch_43

    .line 65
    .line 66
    .line 67
    goto :goto_45

    .line 68
    :catch_43
    move-exception v1

    .line 69
    goto :goto_48

    .line 70
    :cond_45
    :goto_45
    add-int/lit8 v3, v3, 0x1

    .line 71
    .line 72
    goto :goto_1e

    .line 73
    :goto_48
    new-instance v2, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    .line 78
    const-string v3, "getAlarms exception: "

    .line 79
    .line 80
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-static {p0, v1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    :cond_60
    return-object v0
.end method


# virtual methods
.method public h()V
    .registers 4

    .line 1
    invoke-super {p0}, Lcom/mediatek/duraspeed/collector/b;->h()V

    .line 2
    .line 3
    .line 4
    const-class v0, Lcom/android/server/alarm/AlarmManagerService;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const-string v1, "mAlarmStore"

    .line 11
    .line 12
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/a;->c:Ljava/lang/reflect/Field;

    .line 17
    .line 18
    const-class v0, Lcom/android/server/alarm/AlarmStore;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const/4 v1, 0x0

    .line 25
    new-array v1, v1, [Ljava/lang/Class;

    .line 26
    .line 27
    const-string v2, "asList"

    .line 28
    .line 29
    invoke-static {v0, v2, v1}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/a;->d:Ljava/lang/reflect/Method;

    .line 34
    .line 35
    const-class v0, Lcom/android/server/SystemServiceManager;

    .line 36
    .line 37
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    check-cast v0, Lcom/android/server/SystemServiceManager;

    .line 42
    .line 43
    const-class v1, Lcom/android/server/SystemServiceManager;

    .line 44
    .line 45
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const-string v2, "mServices"

    .line 50
    .line 51
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-static {v1, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    if-eqz v0, :cond_56

    .line 60
    .line 61
    check-cast v0, Ljava/util/List;

    .line 62
    .line 63
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    :cond_42
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-eqz v1, :cond_56

    .line 72
    .line 73
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    check-cast v1, Lcom/android/server/SystemService;

    .line 78
    .line 79
    instance-of v2, v1, Lcom/android/server/alarm/AlarmManagerService;

    .line 80
    .line 81
    if-eqz v2, :cond_42

    .line 82
    .line 83
    check-cast v1, Lcom/android/server/alarm/AlarmManagerService;

    .line 84
    .line 85
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/a;->b:Lcom/android/server/alarm/AlarmManagerService;

    .line 86
    .line 87
    :cond_56
    return-void
.end method

.method public i(Landroid/util/ArrayMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/a;->j()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_2b

    .line 6
    .line 7
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_2b

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    :cond_10
    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_2b

    .line 22
    .line 23
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast v0, Lcom/mediatek/duraspeed/manager/a;

    .line 34
    .line 35
    if-eqz v0, :cond_10

    .line 36
    .line 37
    iget v1, v0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 38
    .line 39
    or-int/lit8 v1, v1, 0x4

    .line 40
    .line 41
    iput v1, v0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 42
    .line 43
    goto :goto_10

    .line 44
    :cond_2b
    return-void
.end method
