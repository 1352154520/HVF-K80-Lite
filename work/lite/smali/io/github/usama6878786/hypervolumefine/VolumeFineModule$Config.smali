.class final Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;
.super Ljava/lang/Object;
.source "VolumeFineModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/usama6878786/hypervolumefine/VolumeFineModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Config"
.end annotation


# instance fields
.field coarse:I

.field debug:Z

.field enabled:Z

.field fine:I

.field snap:I

.field steps:I

.field streams:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field threshold:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 741
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule-IA;)V
    .locals 0

    invoke-direct {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$Config;-><init>()V

    return-void
.end method
