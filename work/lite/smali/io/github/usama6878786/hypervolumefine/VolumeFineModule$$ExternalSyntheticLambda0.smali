.class public final synthetic Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# instance fields
.field public final synthetic f$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;->f$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    iput p2, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;->f$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    iget v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->lambda$hookAbsoluteSet$0$io-github-usama6878786-hypervolumefine-VolumeFineModule(IILio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
