.class public final synthetic Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_32

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    .line 9
    .line 10
    check-cast p1, Ljava/lang/Long;

    .line 11
    .line 12
    :try_start_b
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 13
    .line 14
    .line 15
    move-result-wide v1

    .line 16
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_16
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_16} :catch_17

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :catch_17
    new-instance p0, Ljava/lang/NullPointerException;

    .line 25
    .line 26
    const-string p1, "Package name was null for the given id"

    .line 27
    .line 28
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    throw p0

    .line 32
    :pswitch_1f
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 33
    .line 34
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    .line 35
    .line 36
    check-cast p1, Ljava/lang/String;

    .line 37
    .line 38
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 39
    .line 40
    .line 41
    move-result-wide v0

    .line 42
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    nop

    .line 51
    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_1f
    .end packed-switch
.end method
