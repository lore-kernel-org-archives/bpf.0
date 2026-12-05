Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437367;
	b=YApCfb7KSC3vMDvdaUHj9XXgFJ+Y4SsT49867mEOypwHkSxFbLUW6jOu/AwNT+yZ05MF
	 0RGjRyLTEZogqPi8d+l1fmv3JH0r6kdzxhIaQEqL3FK+xzvIds/+vZBg4jbGvWQkYi9yW
	 gLYOVsKopREBNAh2R3SvXV64VoeX2eXgnVmk/Ir+1y2Ev2pai4nw3jIcKj+nhM2rbR8H0
	 HGLo2TxogP7k467Xb6vwrNDgHJrpwV9NLjnFm1fwUgdaRiynX7oCCuNfIHAkiXh02fiMl
	 hxWnbcCUrlpMZ6lV0H/NGzpcE2iiOQS94BHkjkQmAsSsB850ludFvK/q/Rqhc5rC/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437367;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CLL9cBNORk2YJs0taureKF4UBzFoK/w0+GH6Sg6IxmA=;
	b=Yxj6UOyO2qilpkjf27L3PkuLlEpRpl3A8Hu3rxQHVRB7vkNSu27U80cNBve2YiGy4CtI
	 hAiCoKrlJuSA4vT+gp32Xyp9ajt7rlZnyEZB07S5hzKkT/VRlIPcdzR1CVfQ8VeQ2Hccx
	 PGK9rAhBzeCsAoEO926Nmmy0icMEJ/PtoBk/URjlpBE79scejoCQI9a4jnoJu3Vhv0ghl
	 0O7IgVHc2wLhLj3k/ESRW7w2m2O2nFoH15pMRg2ELybdXrPCU9zJ/NCn0N/IwLurkdMk9
	 9D94MB160254rpNu1A1+duCgkv70Wm4uDzhJTp1AE2ZTrxZqflpWfPGONbJ4bWRfJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=mvysv3Zq;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6980D606A322;
	Sat,  5 Dec 2026 02:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6980D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=mvysv3Zq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796437363; x=1796696563;
	bh=CLL9cBNORk2YJs0taureKF4UBzFoK/w0+GH6Sg6IxmA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mvysv3Zq09FT92UCDH3BN2UBk7t2NZAZWxGiKW05KuSesmdUmqa1J9HZEhnjY38PJ
	 uA2eGqfKxdAM6pRn5RMCEJWNL+55EZB0Yev4wFt+d1P1JM+Goj/ckq63g2aP/6lFfy
	 oKyRpqKOQJkREQjuUB4y8xa9LbfFVPh30mODWd596FTmGxSt/lp420jf7NmDHo/Utg
	 rGHd2Ng2+chJ9F45OMCqpbtwxi6hwVcvbS0baq6noXjshaQc1vEewlaOybhdrlbbLe
	 gAijhXQbKnTQyV+5IBAkbJ5NGSpJgBnBl9RKs4dqFIUXRrwwPoy73Q9TyGKXLtooUC
	 vcn+LaVTfrBcg==
Date: Sat, 05 Dec 2026 02:22:38 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, jiayuan.chen@linux.dev
Subject: Re: [PATCH bpf v2 0/3] tcp, bpf: fix CA state on open and the TCP_CONGESTION name check
Message-ID: <t7fsk0hbV-A2qnzjQnX34xQbAvJd3Yj8p5kbhA0zOCrIdWSfCSYkkVn-qQWagoYh8yDYUYvi7yvXHkkS7Cg0hdxW3phTyboXYEK1jo-W384=@1g4.org>
In-Reply-To: <DNCEWOBJTPJF.3VGK5DRAMAV1N@gmail.com>
References: <cover.1796374535.git.p@1g4.org> <DNC9500T7CFW.33DZ9BCBYWA12@gmail.com> <0qI4bliEJoe1Gzuxoccq94xz28S015yDsjw2nfkjEAyABbd6OQ3d8MEGJ5WX6zuDQhbfOH2IxT36YERbqvYrlYwHeaRGXNsWeurXQahMGH0=@1g4.org> <DNCEWOBJTPJF.3VGK5DRAMAV1N@gmail.com>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: a30737a26e66a3abaf9637258706fbd0adc6dba4
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable





On Friday, December 4th, 2026 at 7:36 PM, Alexei Starovoitov <alexei.starov=
oitov@gmail.com> wrote:

> On Fri, Dec 04, 2026 at 01:26 PM Paul Moses <p@1g4.org> wrote:
> > Sorry, I should have been more clear why it's needed.
> >
> > 1. Listener selects ca_noswitch =E2=86=92 listener owns the only struct=
_ops map reference.
> > 2. Link and map fd are closed.
> > 3. Child inherits icsk_ca_ops =3D ca_noswitch but takes no reference.
> > 4. LSM hook switches child to cubic =E2=86=92 tcp_cleanup_congestion_co=
ntrol() drops the
> >    listener=E2=80=99s map reference.
> > 5. Map is freed.
> > 6. Listener close touches the dangling icsk_ca_ops
>=20
> That's the bug that [2] fixes. Its commit log has it:
> "TCP_CONGESTION: puts icsk->icsk_ca_ops, which the child holds no
> reference on."
> The put in step 4 happens in inet_csk_clone_lock(), before
> tcp_ca_openreq_child() runs.
> Patch 2 writes icsk_ca_initialized and icsk_ca_priv only.
> It doesn't get or put icsk_ca_ops.
> Steps 1-6 are the same with and without patch 2.
> So [2] is needed on its own. Patch 2 still doesn't depend on it.
>=20
> Pls drop the "Backport prereq" note from patch 2 when you resend.
>=20

Yes, the refcount bug is independent. My concern is that patch 2 clears CA =
state=20
already initialized by the hook.

    unpatched (#14):          init=3D1 release=3D1
    all patches without [2]:  init=3D2 release=3D1
    all patches with [2]:     init=3D1 release=3D1

Without [2], the child's CA is initialized twice without a release in betwe=
en.

I can move the reset before the hook instead and drop the backport prereq n=
ote,
but I feel like we're making this more complicated than it needs to be.

#ifdef COUNT_BPF

#include <vmlinux.h>
#include <bpf/bpf_helpers.h>
#include <bpf/bpf_tracing.h>

#define SOL_TCP=09=096
#define TCP_CONGESTION=0913

char _license[] SEC("license") =3D "GPL";

struct stats {
=09__u64 init;
=09__u64 release;
};

struct {
=09__uint(type, BPF_MAP_TYPE_ARRAY);
=09__uint(max_entries, 1);
=09__type(key, __u32);
=09__type(value, struct stats);
} stats SEC(".maps");

static __always_inline struct stats *get(void)
{
=09__u32 z =3D 0;

=09return bpf_map_lookup_elem(&stats, &z);
}

SEC("struct_ops")
void BPF_PROG(ca_count_init, struct sock *sk)
{
=09struct stats *s =3D get();

=09if (s)
=09=09s->init++;
}

SEC("struct_ops")
void BPF_PROG(ca_count_release, struct sock *sk)
{
=09struct stats *s =3D get();

=09if (s)
=09=09s->release++;
}

SEC("struct_ops")
__u32 BPF_PROG(ca_count_ssthresh, struct sock *sk)
{
=09return 2;
}

SEC("struct_ops")
void BPF_PROG(ca_count_cong_avoid, struct sock *sk,
=09      __u32 ack, __u32 acked)
{
}

SEC("struct_ops")
__u32 BPF_PROG(ca_count_undo_cwnd, struct sock *sk)
{
=09return 2;
}

SEC(".struct_ops")
struct tcp_congestion_ops ca_count_ops =3D {
=09.init=09=09=3D (void *)ca_count_init,
=09.release=09=3D (void *)ca_count_release,
=09.ssthresh=09=3D (void *)ca_count_ssthresh,
=09.cong_avoid=09=3D (void *)ca_count_cong_avoid,
=09.undo_cwnd=09=3D (void *)ca_count_undo_cwnd,
=09.name=09=09=3D "ca_count",
=09.flags=09=09=3D 1,
};

SEC("lsm_cgroup/inet_csk_clone")
int BPF_PROG(clone, struct sock *newsk,
=09     const struct request_sock *req)
{
=09char name[] =3D "ca_count";

=09if (newsk)
=09=09bpf_setsockopt(newsk, SOL_TCP, TCP_CONGESTION,
=09=09=09       name, sizeof(name));

=09return 1;
}

#else

#define _GNU_SOURCE

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <arpa/inet.h>
#include <bpf/libbpf.h>
#include <bpf/bpf.h>

struct stats {
=09unsigned long long init;
=09unsigned long long release;
};

static int libbpf_print_fn(enum libbpf_print_level level,
=09=09=09   const char *format, va_list args)
{
=09if (level =3D=3D LIBBPF_DEBUG)
=09=09return 0;

=09return vfprintf(stderr, format, args);
}

static int join_cgroup(const char *path)
{
=09char b[64];
=09int fd;

=09snprintf(b, sizeof(b), "%s/cgroup.procs", path);

=09fd =3D open(b, O_WRONLY);
=09if (fd < 0)
=09=09return -1;

=09snprintf(b, sizeof(b), "%d\n", getpid());

=09if (write(fd, b, strlen(b)) < 0) {
=09=09close(fd);
=09=09return -1;
=09}

=09close(fd);
=09return 0;
}

int main(void)
{
=09const char *cgp =3D "/sys/fs/cgroup/count_single";
=09struct bpf_map *st =3D NULL, *sm =3D NULL, *m;
=09struct bpf_program *prog;
=09int lfd, cfd, afd, cg, r;
=09struct bpf_object *obj;
=09struct sockaddr_in sa;
=09struct bpf_link *link;
=09struct stats v =3D {};
=09unsigned int k =3D 0;

=09setvbuf(stderr, NULL, _IONBF, 0);
=09libbpf_set_print(libbpf_print_fn);

=09if (mkdir(cgp, 0755) && errno !=3D EEXIST) {
=09=09perror("mkdir");
=09=09return 1;
=09}

=09if (join_cgroup(cgp)) {
=09=09perror("join");
=09=09return 1;
=09}

=09cg =3D open(cgp, O_RDONLY | O_DIRECTORY);
=09if (cg < 0) {
=09=09perror("open cg");
=09=09return 1;
=09}

=09obj =3D bpf_object__open_file("/count_single.bpf.o", NULL);
=09if (!obj || bpf_object__load(obj)) {
=09=09perror("load bpf");
=09=09return 1;
=09}

=09bpf_object__for_each_map(m, obj) {
=09=09if (bpf_map__type(m) =3D=3D BPF_MAP_TYPE_STRUCT_OPS)
=09=09=09st =3D m;
=09=09else if (!strcmp(bpf_map__name(m), "stats"))
=09=09=09sm =3D m;
=09}

=09prog =3D bpf_object__find_program_by_name(obj, "clone");
=09if (!st || !sm || !prog) {
=09=09fprintf(stderr, "missing objects\n");
=09=09return 1;
=09}

=09link =3D bpf_map__attach_struct_ops(st);
=09if (!link) {
=09=09perror("attach ca");
=09=09return 1;
=09}

=09r =3D bpf_prog_attach(bpf_program__fd(prog), cg,
=09=09=09    BPF_LSM_CGROUP, 0);

=09fprintf(stderr, "LSM attach=3D%d errno=3D%d\n", r, errno);
=09if (r)
=09=09return 1;

=09lfd =3D socket(AF_INET, SOCK_STREAM, 0);
=09if (lfd < 0) {
=09=09perror("lsock");
=09=09return 1;
=09}

=09setsockopt(lfd, SOL_SOCKET, SO_REUSEADDR,
=09=09   &(int){1}, sizeof(int));

=09memset(&sa, 0, sizeof(sa));
=09sa.sin_family =3D AF_INET;
=09sa.sin_port =3D htons(25033);

=09inet_pton(AF_INET, "127.0.0.1", &sa.sin_addr);

=09if (bind(lfd, (struct sockaddr *)&sa, sizeof(sa))) {
=09=09perror("bind");
=09=09return 1;
=09}

=09if (listen(lfd, 8)) {
=09=09perror("listen");
=09=09return 1;
=09}

=09cfd =3D socket(AF_INET, SOCK_STREAM, 0);

=09r =3D connect(cfd, (struct sockaddr *)&sa, sizeof(sa));
=09fprintf(stderr, "connect=3D%d errno=3D%d\n", r, errno);

=09afd =3D accept(lfd, NULL, NULL);
=09fprintf(stderr, "accept=3D%d errno=3D%d\n", afd, errno);

=09if (afd >=3D 0) {
=09=09char cc[32] =3D {};
=09=09socklen_t cl =3D sizeof(cc) - 1;

=09=09if (getsockopt(afd, IPPROTO_TCP, TCP_CONGESTION,
=09=09=09       cc, &cl) =3D=3D 0)
=09=09=09fprintf(stderr, "CHILD_CC=3D%s\n", cc);
=09}

=09close(afd);
=09close(cfd);
=09close(lfd);

=09usleep(200000);

=09if (bpf_map_lookup_elem(bpf_map__fd(sm), &k, &v) =3D=3D 0)
=09=09fprintf(stderr, "STATS init=3D%llu release=3D%llu\n",
=09=09=09v.init, v.release);

=09close(cg);

=09fprintf(stderr, "DONE\n");
=09sleep(2);

=09return 0;
}

#endif
