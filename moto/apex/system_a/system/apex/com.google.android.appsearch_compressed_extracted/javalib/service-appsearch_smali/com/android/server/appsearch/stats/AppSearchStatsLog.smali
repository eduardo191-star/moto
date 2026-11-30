.class public abstract Lcom/android/server/appsearch/stats/AppSearchStatsLog;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static write(IIIIIIIIIIIIIIIIIIIZIIIIJIIIIIIIZZZZIIIIIZI)V
    .registers 46

    .line 59
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    const/16 v1, 0x181

    .line 60
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 61
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 62
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 63
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 p0, 0x1

    .line 64
    invoke-virtual {v0, p0, p0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 65
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 66
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 67
    invoke-static {v0, p5, p6, p7, p8}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 68
    invoke-static {v0, p9, p10, p11, p12}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    const/4 p0, 0x0

    move/from16 p2, p14

    move/from16 p3, p15

    .line 69
    invoke-static {v0, p0, p13, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p16

    .line 70
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p17

    .line 71
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p18

    .line 72
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p19

    .line 73
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p20

    move/from16 p1, p21

    move/from16 p2, p22

    move/from16 p3, p23

    .line 74
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move-wide/from16 p0, p24

    .line 75
    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p26

    .line 76
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p27

    .line 77
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p28

    move/from16 p1, p29

    move/from16 p2, p30

    move/from16 p3, p31

    .line 78
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p32

    .line 79
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p33

    .line 80
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p34

    .line 81
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p35

    .line 82
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p36

    .line 83
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p37

    .line 84
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p38

    .line 85
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p39

    .line 86
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p40

    .line 87
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p41

    .line 88
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p42

    .line 89
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p43

    .line 90
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 91
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 92
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static write(IIIIIIIIIIIIIIIIZIIIIIIIIIIIIIIIIJZIIIIIIIIIIIIIIZIIIIIIJJIIIIIIIIIII)V
    .registers 74

    .line 1
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    const/16 v1, 0x174

    .line 2
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 3
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 4
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 5
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 p0, 0x1

    .line 6
    invoke-virtual {v0, p0, p0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 7
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 8
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 9
    invoke-static {v0, p5, p6, p7, p8}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 10
    invoke-static {v0, p9, p10, p11, p12}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 11
    invoke-virtual {v0, p13}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p14

    .line 12
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p15

    .line 13
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p16

    .line 14
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p17

    move/from16 p1, p18

    move/from16 p2, p19

    move/from16 p3, p20

    .line 15
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p21

    move/from16 p1, p22

    move/from16 p2, p23

    move/from16 p3, p24

    .line 16
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p25

    move/from16 p1, p26

    move/from16 p2, p27

    move/from16 p3, p28

    .line 17
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p29

    move/from16 p1, p30

    move/from16 p2, p31

    move/from16 p3, p32

    .line 18
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move-wide/from16 p0, p33

    .line 19
    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p35

    .line 20
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p36

    .line 21
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p37

    move/from16 p1, p38

    move/from16 p2, p39

    move/from16 p3, p40

    .line 22
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p41

    move/from16 p1, p42

    move/from16 p2, p43

    move/from16 p3, p44

    .line 23
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p45

    move/from16 p1, p46

    move/from16 p2, p47

    move/from16 p3, p48

    .line 24
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p49

    .line 25
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p50

    .line 26
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p51

    .line 27
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p52

    .line 28
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p53

    move/from16 p1, p54

    move/from16 p2, p55

    move/from16 p3, p56

    .line 29
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move-wide/from16 p0, p57

    .line 30
    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 p0, p59

    .line 31
    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p61

    .line 32
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p62

    .line 33
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p63

    move/from16 p1, p64

    move/from16 p2, p65

    move/from16 p3, p66

    .line 34
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p67

    move/from16 p1, p68

    move/from16 p2, p69

    move/from16 p3, p70

    .line 35
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p71

    .line 36
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 37
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 38
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static write(IIIIIIIIIIIIIIJ)V
    .registers 18

    .line 93
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    const/16 v1, 0x243

    .line 94
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 95
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 96
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 97
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 p0, 0x1

    .line 98
    invoke-virtual {v0, p0, p0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 99
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 100
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 101
    invoke-static {v0, p5, p6, p7, p8}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 102
    invoke-static {v0, p9, p10, p11, p12}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 103
    invoke-virtual {v0, p13}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move-wide/from16 p0, p14

    .line 104
    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 105
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 106
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static write(IIIIIIIIIIIIIIJIIIIIIII)V
    .registers 26

    .line 39
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    const/16 v1, 0x15c

    .line 40
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 41
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 42
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 43
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 p0, 0x1

    .line 44
    invoke-virtual {v0, p0, p0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 45
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 46
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 47
    invoke-static {v0, p5, p6, p7, p8}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 48
    invoke-static {v0, p9, p10, p11, p12}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 49
    invoke-virtual {v0, p13}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 p0, 0x0

    .line 50
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    move-wide/from16 p0, p14

    .line 51
    invoke-virtual {v0, p0, p1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p16

    move/from16 p1, p17

    move/from16 p2, p18

    move/from16 p3, p19

    .line 52
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p20

    .line 53
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p21

    .line 54
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p22

    .line 55
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p23

    .line 56
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 57
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 58
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static write(IIIIIIIIIIJJJ[J[I[I[I[I[I[IIIIIII)V
    .registers 31

    .line 107
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    const/16 v1, 0x15b

    .line 108
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 109
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 110
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 111
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 p0, 0x1

    .line 112
    invoke-virtual {v0, p0, p0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 113
    invoke-virtual {v0, p3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 114
    invoke-virtual {v0, p4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 115
    invoke-static {v0, p5, p6, p7, p8}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 116
    invoke-virtual {v0, p9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 117
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 118
    invoke-virtual {v0, p10, p11}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 119
    invoke-virtual {v0, p12, p13}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 p1, p14

    .line 120
    invoke-virtual {v0, p1, p2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-object/from16 p1, p16

    .line 121
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeLongArray([J)Landroid/util/StatsEvent$Builder;

    move-object/from16 p1, p17

    .line 122
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    move-object/from16 p1, p18

    .line 123
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 124
    invoke-virtual {v0, p0, p0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    move-object/from16 p0, p19

    .line 125
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    move-object/from16 p0, p20

    .line 126
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    move-object/from16 p0, p21

    .line 127
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    move-object/from16 p0, p22

    .line 128
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p23

    .line 129
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 p0, p24

    move/from16 p1, p25

    move/from16 p2, p26

    move/from16 p3, p27

    .line 130
    invoke-static {v0, p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 p0, p28

    .line 131
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 132
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 133
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method
