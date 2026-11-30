.class public Lb/a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:J

.field private d:Ljava/lang/String;

.field private e:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lb/a;->g(Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p2}, Lb/a;->f(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p3, p4}, Lb/a;->j(J)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p5}, Lb/a;->h(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string p1, "1"

    .line 17
    .line 18
    invoke-virtual {p1, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    invoke-virtual {p0, p1}, Lb/a;->i(Z)V

    .line 23
    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public a()I
    .registers 1

    .line 1
    iget p0, p0, Lb/a;->b:I

    .line 2
    .line 3
    return p0
.end method

.method public b()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lb/a;->a:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public c()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lb/a;->d:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public d()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lb/a;->c:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public e()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lb/a;->e:Z

    .line 2
    .line 3
    return p0
.end method

.method public f(I)V
    .registers 2

    .line 1
    iput p1, p0, Lb/a;->b:I

    .line 2
    .line 3
    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lb/a;->a:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lb/a;->d:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public i(Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Lb/a;->e:Z

    .line 2
    .line 3
    return-void
.end method

.method public j(J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lb/a;->c:J

    .line 2
    .line 3
    return-void
.end method
