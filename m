Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859176;
	b=nr9f+8oZ+IkSqx4ldNrroaxddzX2Lbjrc/tgxahziksrmsUZRHdWqaTL4oOD+gjrohtn
	 l3OyJVpfMkiW6WnDLawVi+wg9C6ybb/484bM1YhLB4Dr/dGvuX7Lc3BT1tkSnQ8hC2h27
	 +ytQgJIdcH85OGW28MmK4HJoM2BEqmDyQ6E1Da1NMB8UdCBTU+3JAu6dLCtldAOvFNYbe
	 bxZ9M3VO3g5Ydn0BfPCEHiBGnqPXD8rlTMgz6Otb3v83/q4WjbPQLwPDfsYintAri43ni
	 5Xf+aaMTAkakj28lcRA46hWjBs1arJMGLe8gVjnqH7mE3zKXZ0gJa2y32pua7QpoKtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8NI7KAizlSea+/BMKMjhtCGKysQqeuK+N7UHnldXHg0=;
	b=ykdZRdkAxjweha79p8qzO8DGZnxjbAmNObaLliruotHN012l3LhWKjPIdRuZl4XdpqNd
	 wb71h1sBXOWBU9MYcfAEdPm6ehjDGWXPvZD3egLflR+ghUHmqR8xBHGLf84HPKyw63k7K
	 Foo6JydDP1wGKoLmDKIja+ChVy9ASSRVSSSz17JO28LBqD4dOs4Ko+81jBDuI8jJo3i1L
	 pXQMkJjiZf/0Sk9w4n9zHwRRzW2+q0l3L8R+TbvO5dtoO9PbcMEESRyMyo+04CzNryepj
	 WTHODSXP7cgWFvJBMrtzadGk1QQyPhnPfRISsg/b85Wpc+UfJ7iJabIfFIaNtnF8Gog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJa3hsjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F305606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F305606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJa3hsjH
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso190595a12.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:32:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859174; cv=none;
        d=google.com; s=arc-20260327;
        b=qKaiTx+cT5mCcQ9d8hqdoTh2YBc2NQcrXkhFkYIBaR9loz2cBOGCg1n0gMYjnKsq32
         ABekvIX8RkMmB7lP7b6WHAjZR09716Prb9k0RparSaQWqEKIOns0jpjgWsDx3EsXWP55
         7+Bt1ermfSbvs4YUoLEn79lwttr/0tqH/Bs6w8MGohZv7P0lU8qW5CtpUMfmo9SKVe6n
         maeaA9xKnqNqYnZ1q8T+5MSfoUL/KrOClldTUZOxd2jFhhzbUvl7BX2H3lODJ0HQhWVm
         24HrHphLV8U/9yFeDfH/w0jJfdNRhLE3MCiXblFpI64sGo3Gn2GRyHJpxvYNvQlaSq1R
         j4CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8NI7KAizlSea+/BMKMjhtCGKysQqeuK+N7UHnldXHg0=;
        fh=M+KfG396rGsXbpzg9P+ynXg3m/hPti2JNr1HK2KAqMY=;
        b=E+UTV6yBzk297uxXXlia+upCuCnqhSRtuvh4Q4t1mdJVurfZ4jsEStwAeiTjSLH5SK
         5eseT6yYaRtDU7O21tma96V45KA4rzvD1p+3zDFkBVGU0xEYiplj18e8eTPrglUd1TW8
         N45/SKs7bzYZmOSspKcbzrtA4jZvG9E+5PXnxgVYVHkLcjs3gLFVKnFylfvg6xg/imlI
         x9Z/XLJKDvareGYsWxGkGELB1gcA9zZ8e/71LsErpcEshwNkMeC7Wq25bhmcX01vkXaB
         XRZlXXMCkzmyQT/TvrZk41El9vi8da5s+GAe7cjqH2Ck2NVBgFkolMFdIe/Lm7wsMOy4
         Hx3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796859174; x=1797463974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8NI7KAizlSea+/BMKMjhtCGKysQqeuK+N7UHnldXHg0=;
        b=RJa3hsjHPwfrAyL9Sf2ZmvmLQa8oabXdSLbIE86p2ADDm1hP7mFtb9Ldt4uwNeanvj
         7ZLgrYzBFW/YAPg7GwCzIQ9lynvt9YaeyYY5g73rPy85oGADvd8LGfyJi7xPQk70B0N1
         hDrJy9N7f6S7KWHwN0VFth8RJKwifnEP1L8QGafQOtOI8GtKjmajQQ5zbNlZNGmBdP0L
         mK3PJUsquhyMrf/Sh3Cu7TCQjR1y+UXVOLPS+Kp0vdeBos/2xXbI1Xq4eB6+1pwDRtXI
         VJN2P7KrDv1YaN8bSuAgpjNjY6fQ+jzEOjMYV9Z74DPCWmV+Ncr861v6brj5p4Tdd2b4
         /qhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859174; x=1797463974;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NI7KAizlSea+/BMKMjhtCGKysQqeuK+N7UHnldXHg0=;
        b=wcjOuxOPWE9JItN9tD3Xtkma4aTO+A5xBAw7zf4ea9l3ZvxKCsrZrWwjNSEVfkyjkW
         i8DloisLCu8TaojWNW4wKcdeNEnCJ+JODjPSMG4S/ejrRqXtHknKWphBaKlFfgy5bheq
         eoIoDq55FqaugheI5Ywnyei1u5pxpw74uJ9YTS+pdmkrKwF5eX7xwf68wGBnoNWuXjJQ
         R0MPshK2Yz9xXXvIT4YAs/OLcdHoIyuUCdQeltllJ8JTNficNJQy56igu/cR9vXASJcC
         CnnLnsrpv0kYqCQSlusxYiwjxZh2t0Wu+64w6Zm9LAZUAsWiqQiOQIg8u+SOhnDwsedH
         vZ1w==
X-Forwarded-Encrypted: i=1; AL+hErEuMtTyqZ+F90M5ShH2Mph+fC8pxdUVrhHYuoQcdnbOxPWKgga8QsedfyKDaee2H2jP4vY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qq4jZNa1ObTmBBOVxlYYPyCdmqafznXv25ycqa9x2YjOCp3UT
	2XjR1XzTSz3OcJw5TSnY6G9wNspf4M61zmo3yGIyjCd2UdJCyjJoRdIjGTkpjier+VP1tumepMG
	v6SFZdhspuI2lx6bTb2ozLzneAzC2rP8=
X-Gm-Gg: AZFdTZc55oBWkgs6zvWEMYlyKkS8Yh+VezjLegyZB4fFdc8aScQ20TIw1ClZdn3iiYR
	2byfLzYpI1/en+w+N9Dji3xHfNdWz00mXr96TgU2jHsf6nYrbVu9DDJ82KQAMqH3/6yp9cRMRFk
	GwMIgeQEtSxKstfQcr/LAAI/aV0RGctbtTzKJQA8w4ltkZeayhEKllzXyEiXTPCOhQD4GuDLsvE
	v/CHXXAWcn/Dytzlq0yXonaHHDEtWN9G5wWwKzbDbKOB1s6QUM0zl+I0StEQcUZJA+6rqOyQtUf
	dKWGoR1i23wq53dFwgSuC33kVT1fT1tHrmtSIGqrobWWN1b1BinNvWvFqaTR74c3g+8xnfTa4T/
	s3VS47JOYwuvrv6pfzAB2sCq0Ty4pc2jvBzPP6Hs7EO62OYnN+PAtaOvfu+g2zwgeBkwKILTNzr
	1Tl0ac9oa1KAhY6yziKsS7LFKGi8KhP+lUJgJYGW/6yEFtZywv9WQ=
X-Received: by 2002:a05:6a21:6487:b0:3e0:df21:9df2 with SMTP id
 adf61e73a8af0-41dae1a3c3bmr801177637.10.1796859174189; Wed, 09 Dec 2026
 15:32:54 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
In-Reply-To: <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
From: Phong For Work <phongforwork06@gmail.com>
Date: Thu, 10 Dec 2026 06:32:41 +0700
X-Gm-Features: Aa3M54pmjIYHjdFFIBKF4h9kPS0tOpNygBFDAQYzHjIwyrbxzodzBE26Z4GJFL0
Message-ID: <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

Thanks - tested your diff.  Applied it verbatim on top of v7.3.8 (the hunks
applied with offsets because 7.3.8 predates the .validate change), built a
kernel with CONFIG_IO_URING_BPF_OPS=3Dy / CONFIG_DEBUG_INFO_BTF=3Dy, and ra=
n the
reproducer (plain-text C source inline below, no binary attachment).

Before the patch (pristine 7.3.8):

  [+] L1 installed map1 on ring A (fd 200)
  [*] link M2 while ring A busy: -1 (Device or resource busy)
  [+] L2 installed map1 on ring B (fd 200 reused)
  [*] link M2 while ring B busy: -1 (Device or resource busy)
  [*] closed old link L1
  [+] link M2 after closing L1: success (fd=3D8)

  =3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D
  VULNERABLE: closing stale link L1 ejected ring B (map1 registration
made by L2);
  ring B was free for map2 afterwards.

After your patch:

  [*] BTF: io_uring_bpf_ops=3D111141, value_type=3D83925 (size=3D128)
  [*] layout: data_off=3D64 loop_step=3D0 ring_fd=3D8
  [*] reusable ring_fd =3D 200
  [+] L1 installed map1 on ring A (fd 200)
  [*] link M2 while ring A busy: -1 (Device or resource busy)
  [+] L2 installed map1 on ring B (fd 200 reused)
  [*] link M2 while ring B busy: -1 (Device or resource busy)
  [*] closed old link L1
  [-] link M2 after closing L1: Device or resource busy

  =3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D
  NOT VULNERABLE: closing stale link L1 did not eject ring B;
  link_create(M2) correctly stayed -EBUSY.

The added ops->link field does not change the struct_ops map value layout
here (common at 0, data at 64, size 128, loop_step@0, ring_fd@8), so
userspace BTF-based setup is unaffected.

Please feel free to add, for the final commit:

Tested-by: Tuan Phong <phongforwork06@gmail.com>

Exact applied diff and the reproducer source follow inline.

Thanks,
Tuan Phong

-------- applied diff (Jens' proposal, on v7.3.8) --------
--- a/io_uring/bpf-ops.h 2026-12-05 19:19:17.000000000 -0500
+++ b/io_uring/bpf-ops.h 2026-12-09 17:55:43.721782222 -0500
@@ -10,11 +10,15 @@
  IOU_REGION_SQ,
 };

+struct bpf_link;
+
 struct io_uring_bpf_ops {
  int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);

  __u32 ring_fd;
  void *priv;
+ /* link that made the registration in ->priv, NULL if not link based */
+ struct bpf_link *link;
 };

 #ifdef CONFIG_IO_URING_BPF_OPS
--- a/io_uring/bpf-ops.c 2026-12-05 19:19:17.000000000 -0500
+++ b/io_uring/bpf-ops.c 2026-12-09 17:55:43.721972618 -0500
@@ -173,7 +173,8 @@
  return 0;
 }

-static int io_install_bpf(struct io_ring_ctx *ctx, struct
io_uring_bpf_ops *ops)
+static int io_install_bpf(struct io_ring_ctx *ctx, struct
io_uring_bpf_ops *ops,
+  struct bpf_link *link)
 {
  if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
  return -EOPNOTSUPP;
@@ -188,6 +189,7 @@
  return -EINVAL;

  ops->priv =3D ctx;
+ ops->link =3D link;
  ctx->bpf_ops =3D ops;
  ctx->loop_step =3D ops->loop_step;
  return 0;
@@ -207,7 +209,7 @@

  scoped_guard(mutex, &io_bpf_ctrl_mutex) {
  guard(mutex)(&ctx->uring_lock);
- ret =3D io_install_bpf(ctx, ops);
+ ret =3D io_install_bpf(ctx, ops, link);
  }

  fput(file);
@@ -224,6 +226,7 @@
  return;

  ops->priv =3D NULL;
+ ops->link =3D NULL;
  ctx->bpf_ops =3D NULL;
  ctx->loop_step =3D NULL;
 }
@@ -234,6 +237,8 @@
  struct io_ring_ctx *ctx;

  guard(mutex)(&io_bpf_ctrl_mutex);
+ if (ops->link !=3D link)
+ return;
  ctx =3D ops->priv;
  if (ctx) {
  guard(mutex)(&ctx->uring_lock);

-------- reproducer: f10_bpf_link_owner.c (plain text) --------
// f10_bpf_link_owner.c =C3=A2=E2=82=AC=E2=80=9D reproducer for io_uring st=
ruct_ops
link-ownership bug
//
// Bug (unfixed in mainline as of 2026-12-09):
//   io_uring/bpf-ops.c: bpf_io_unreg(void *kdata, struct bpf_link
*link) ignores
//   its @link argument and ejects whatever ops->priv currently points at.
//
// A struct_ops map stores a numeric ring_fd, resolved with fget() at every
// .reg.  If ring A dies and the same fd number is reused for ring B, a sec=
ond
// BPF_LINK_CREATE on the same map installs ring B.  Closing the *old* link=
 L1
// then runs .unreg(L1) and ejects ring B, even though L1 never owned B.
//
// Reproducer steps:
//   1. parse vmlinux BTF: IDs/sizes of "io_uring_bpf_ops" and
//      "bpf_struct_ops_io_uring_bpf_ops"
//   2. load a trivial BPF_PROG_TYPE_STRUCT_OPS program (mov r0,0; exit),
//      attach_btf_id =3D io_uring_bpf_ops, expected_attach_type =3D 0 (loo=
p_step)
//   3. create a BPF_F_LINK struct_ops map, update it with
//      { loop_step =3D prog_fd, ring_fd =3D N }, create link L1 -> install=
s ring A
//   4. create map M2 (separate prog), link_create(M2) must fail -EBUSY
//   5. close ring A, create ring B, dup2 it to the same fd number N
//   6. link_create(M) =3D L2 -> installs ring B
//   7. link_create(M2) still fails -EBUSY (ring B busy)
//   8. close(L1) -> .unreg(L1) ejects ring B  [BUG]
//   9. link_create(M2) now succeeds -> proof that L1 closed somebody else'=
s
//      registration
//
// Build: gcc -O2 -static -Wall -o f10_bpf_link_owner f10_bpf_link_owner.c
// Run as root (needs CAP_BPF/CAP_PERFMON) in a kernel with
// CONFIG_IO_URING_BPF_OPS=3Dy and CONFIG_DEBUG_INFO_BTF=3Dy.

#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>
#include <errno.h>
#include <fcntl.h>
#include <sys/syscall.h>
#include <sys/stat.h>
#include <linux/bpf.h>
#include <linux/btf.h>
#include <linux/io_uring.h>

#ifndef BTF_KIND_DECL_TAG
#define BTF_KIND_DECL_TAG 17
#endif
#ifndef BTF_KIND_ENUM64
#define BTF_KIND_ENUM64 19
#endif

static int sys_bpf(int cmd, union bpf_attr *attr) {
    return syscall(__NR_bpf, cmd, attr, sizeof(*attr));
}

/* ---------------- minimal BTF parser ---------------- */

struct btf_blob {
    const char *base;
    size_t len;
    const char *types;
    uint32_t type_len;
    const char *strs;
};

static void *read_file(const char *path, size_t *out_len) {
    int fd =3D open(path, O_RDONLY);
    if (fd < 0) return NULL;
    struct stat st;
    if (fstat(fd, &st) < 0 || st.st_size <=3D 0) { close(fd); return NULL; =
}
    void *buf =3D malloc(st.st_size);
    if (!buf) { close(fd); return NULL; }
    size_t off =3D 0;
    while (off < (size_t)st.st_size) {
        ssize_t r =3D read(fd, (char *)buf + off, st.st_size - off);
        if (r <=3D 0) { free(buf); close(fd); return NULL; }
        off +=3D r;
    }
    close(fd);
    *out_len =3D st.st_size;
    return buf;
}

static uint32_t tk(const struct btf_type *t) { return (t->info >> 24) & 0x1=
f; }
static uint32_t tv(const struct btf_type *t) { return t->info & 0xffff; }

static size_t btf_type_bytes(const struct btf_type *t) {
    uint32_t kind =3D tk(t), vlen =3D tv(t);
    switch (kind) {
    case BTF_KIND_INT:        return sizeof(*t) + 4;
    case BTF_KIND_ARRAY:      return sizeof(*t) + sizeof(struct btf_array);
    case BTF_KIND_STRUCT:
    case BTF_KIND_UNION:      return sizeof(*t) + vlen * sizeof(struct
btf_member);
    case BTF_KIND_ENUM:       return sizeof(*t) + vlen * sizeof(struct
btf_enum);
    case BTF_KIND_FUNC_PROTO: return sizeof(*t) + vlen * sizeof(struct
btf_param);
    case BTF_KIND_VAR:        return sizeof(*t) + sizeof(struct btf_var);
    case BTF_KIND_DATASEC:    return sizeof(*t) + vlen * sizeof(struct
btf_var_secinfo);
    case BTF_KIND_DECL_TAG:   return sizeof(*t) + sizeof(struct btf_decl_ta=
g);
    case BTF_KIND_ENUM64:     return sizeof(*t) + vlen * 12;
    default:                  return sizeof(*t);
    }
}

static int btf_init(struct btf_blob *b, const char *path) {
    memset(b, 0, sizeof(*b));
    b->base =3D read_file(path, &b->len);
    if (!b->base) return -1;
    const struct btf_header *h =3D (const struct btf_header *)b->base;
    if (h->magic !=3D 0xeb9f || h->hdr_len + h->type_len > b->len) return -=
1;
    b->types =3D b->base + h->hdr_len + h->type_off;
    b->type_len =3D h->type_len;
    b->strs =3D b->base + h->hdr_len + h->str_off;
    return 0;
}

static const struct btf_type *btf_find_struct(struct btf_blob *b,
const char *name,
                                              uint32_t *out_id) {
    const char *p =3D b->types, *end =3D b->types + b->type_len;
    uint32_t id =3D 1;
    while (p + sizeof(struct btf_type) <=3D end) {
        const struct btf_type *t =3D (const struct btf_type *)p;
        if (tk(t) =3D=3D BTF_KIND_STRUCT &&
            !strcmp(b->strs + t->name_off, name)) {
            if (out_id) *out_id =3D id;
            return t;
        }
        p +=3D btf_type_bytes(t);
        id++;
    }
    return NULL;
}

static int btf_member_off(struct btf_blob *b, const struct btf_type *t,
                          const char *name, uint32_t *type_id) {
    const struct btf_member *m =3D (const struct btf_member *)(t + 1);
    for (uint32_t i =3D 0; i < tv(t); i++) {
        if (!strcmp(b->strs + m[i].name_off, name)) {
            if (type_id) *type_id =3D m[i].type;
            return m[i].offset / 8;
        }
    }
    return -1;
}

/* ---------------- bpf helpers ---------------- */

static int load_loop_prog(uint32_t attach_btf_id) {
    struct bpf_insn insns[2];
    memset(insns, 0, sizeof(insns));
    insns[0].code =3D 0xb7;   /* BPF_ALU64 | BPF_MOV | BPF_K */
    insns[0].dst_reg =3D 0;
    insns[0].imm =3D 0;
    insns[1].code =3D 0x95;   /* BPF_EXIT */
    static char logbuf[1 << 16];
    memset(logbuf, 0, sizeof(logbuf));

    union bpf_attr a;
    memset(&a, 0, sizeof(a));
    a.prog_type =3D BPF_PROG_TYPE_STRUCT_OPS;
    a.insn_cnt =3D 2;
    a.insns =3D (uint64_t)(unsigned long)insns;
    a.license =3D (uint64_t)(unsigned long)"GPL";
    a.attach_btf_id =3D attach_btf_id;
    a.expected_attach_type =3D 0;   /* member index of loop_step */
    a.log_level =3D 1;
    a.log_buf =3D (uint64_t)(unsigned long)logbuf;
    a.log_size =3D sizeof(logbuf);
    int fd =3D sys_bpf(BPF_PROG_LOAD, &a);
    if (fd < 0)
        fprintf(stderr, "BPF_PROG_LOAD failed: %s\n%s\n",
strerror(errno), logbuf);
    return fd;
}

/* The kernel requires a non-kernel BTF fd when btf_vmlinux_value_type_id i=
s
 * used (map_create_alloc -> btf_get_by_fd(attr->btf_fd)).  Any loaded BTF
 * works; it is not used to resolve the struct_ops value type. */
static int load_dummy_btf(void) {
    struct {
        struct btf_header hdr;
        struct { uint32_t name_off, info, size, int_data; } int_type;
        char strs[5];
    } __attribute__((packed)) blob;
    memset(&blob, 0, sizeof(blob));
    blob.hdr.magic =3D 0xeb9f;
    blob.hdr.version =3D 1;
    blob.hdr.hdr_len =3D sizeof(struct btf_header);
    blob.hdr.type_off =3D 0;
    blob.hdr.type_len =3D sizeof(blob.int_type);
    blob.hdr.str_off =3D sizeof(blob.int_type);
    blob.hdr.str_len =3D sizeof(blob.strs);
    blob.int_type.name_off =3D 1;                 /* "int" */
    blob.int_type.info =3D (1u << 24);            /* BTF_KIND_INT, vlen 0 *=
/
    blob.int_type.size =3D 4;
    blob.int_type.int_data =3D (1u << 24) | 32;   /* signed, 32 bits */
    memcpy(blob.strs, "\0int", 4);
    static char logbuf[4096];
    union bpf_attr a;
    memset(&a, 0, sizeof(a));
    a.btf =3D (uint64_t)(unsigned long)&blob;
    a.btf_size =3D sizeof(blob);
    a.btf_log_buf =3D (uint64_t)(unsigned long)logbuf;
    a.btf_log_size =3D sizeof(logbuf);
    a.btf_log_level =3D 1;
    int fd =3D sys_bpf(BPF_BTF_LOAD, &a);
    if (fd < 0)
        fprintf(stderr, "BPF_BTF_LOAD failed: %s\n%s\n",
strerror(errno), logbuf);
    return fd;
}
static int create_struct_ops_map(uint32_t value_type_id, uint32_t value_siz=
e,
                                 int btf_fd) {
    union bpf_attr a;
    memset(&a, 0, sizeof(a));
    a.map_type =3D BPF_MAP_TYPE_STRUCT_OPS;
    a.key_size =3D 4;
    a.value_size =3D value_size;
    a.max_entries =3D 1;
    a.map_flags =3D BPF_F_LINK;
    a.btf_fd =3D btf_fd;
    a.btf_vmlinux_value_type_id =3D value_type_id;
    int fd =3D sys_bpf(BPF_MAP_CREATE, &a);
    if (fd < 0)
        fprintf(stderr, "BPF_MAP_CREATE failed: %s\n", strerror(errno));
    return fd;
}

static int update_struct_ops_map(int map_fd, int prog_fd, uint32_t ring_fd,
                                 uint32_t value_size, int data_off,
                                 int ring_fd_off) {
    uint8_t *val =3D calloc(1, value_size);
    if (!val) return -1;
    *(uint64_t *)(val + data_off) =3D (uint64_t)(uint32_t)prog_fd;
    *(uint32_t *)(val + data_off + ring_fd_off) =3D ring_fd;
    uint32_t key =3D 0;
    union bpf_attr a;
    memset(&a, 0, sizeof(a));
    a.map_fd =3D map_fd;
    a.key =3D (uint64_t)(unsigned long)&key;
    a.value =3D (uint64_t)(unsigned long)val;
    a.flags =3D BPF_ANY;
    int ret =3D sys_bpf(BPF_MAP_UPDATE_ELEM, &a);
    if (ret < 0)
        fprintf(stderr, "BPF_MAP_UPDATE_ELEM failed: %s\n", strerror(errno)=
);
    free(val);
    return ret;
}

static int create_struct_ops_link(int map_fd) {
    union bpf_attr a;
    memset(&a, 0, sizeof(a));
    a.link_create.map_fd =3D map_fd;
    a.link_create.attach_type =3D BPF_STRUCT_OPS;
    return sys_bpf(BPF_LINK_CREATE, &a);
}

static int make_ring(void) {
    struct io_uring_params p;
    memset(&p, 0, sizeof(p));
    p.flags =3D IORING_SETUP_DEFER_TASKRUN | IORING_SETUP_SINGLE_ISSUER;
    return syscall(__NR_io_uring_setup, 8, &p);
}

static int retry_link(int map_fd, int ms) {
    for (int i =3D 0; i < ms; i++) {
        int fd =3D create_struct_ops_link(map_fd);
        if (fd >=3D 0) return fd;
        if (errno !=3D EBUSY && errno !=3D EBADF) return fd;
        usleep(1000);
    }
    return create_struct_ops_link(map_fd);
}

int main(void) {
    struct btf_blob btf;
    uint32_t id_ops =3D 0, id_value =3D 0;
    const struct btf_type *t_ops, *t_value;

    if (btf_init(&btf, "/sys/kernel/btf/vmlinux")) {
        fprintf(stderr, "cannot read /sys/kernel/btf/vmlinux\n");
        return 1;
    }
    t_ops =3D btf_find_struct(&btf, "io_uring_bpf_ops", &id_ops);
    t_value =3D btf_find_struct(&btf, "bpf_struct_ops_io_uring_bpf_ops",
&id_value);
    if (!t_ops || !t_value) {
        fprintf(stderr, "BTF types not found (id_ops=3D%u id_value=3D%u)\n"=
,
                id_ops, id_value);
        return 1;
    }
    uint32_t value_size =3D t_value->size;
    uint32_t data_type =3D 0;
    int data_off =3D btf_member_off(&btf, t_value, "data", &data_type);
    int loop_off =3D btf_member_off(&btf, t_ops, "loop_step", NULL);
    int ring_off =3D btf_member_off(&btf, t_ops, "ring_fd", NULL);
    if (data_off < 0 || loop_off < 0 || ring_off < 0 || data_type !=3D id_o=
ps) {
        fprintf(stderr, "bad BTF layout: data_off=3D%d loop=3D%d ring=3D%d
data_type=3D%u\n",
                data_off, loop_off, ring_off, data_type);
        return 1;
    }
    printf("[*] BTF: io_uring_bpf_ops=3D%u, value_type=3D%u (size=3D%u)\n",
           id_ops, id_value, value_size);
    printf("[*] layout: data_off=3D%d loop_step=3D%d ring_fd=3D%d\n",
           data_off, loop_off, ring_off);

    /* choose a free fd number that we will reuse across rings */
    int nfd =3D 200;
    while (fcntl(nfd, F_GETFD) !=3D -1) nfd++;
    printf("[*] reusable ring_fd =3D %d\n", nfd);

    int btf_fd =3D load_dummy_btf();
    if (btf_fd < 0) return 1;

    int prog1 =3D load_loop_prog(id_ops);
    int prog2 =3D load_loop_prog(id_ops);
    if (prog1 < 0 || prog2 < 0) return 1;

    int map1 =3D create_struct_ops_map(id_value, value_size, btf_fd);
    int map2 =3D create_struct_ops_map(id_value, value_size, btf_fd);
    if (map1 < 0 || map2 < 0) return 1;

    /* ring A at our chosen fd number */
    int ra =3D make_ring();
    if (ra < 0) { perror("io_uring_setup A"); return 1; }
    if (dup2(ra, nfd) !=3D nfd) { perror("dup2 A"); return 1; }
    close(ra);

    if (update_struct_ops_map(map1, prog1, nfd, value_size, data_off,
ring_off)) return 1;
    if (update_struct_ops_map(map2, prog2, nfd, value_size, data_off,
ring_off)) return 1;

    int l1 =3D create_struct_ops_link(map1);
    if (l1 < 0) { fprintf(stderr, "link L1 failed: %s\n",
strerror(errno)); return 1; }
    printf("[+] L1 installed map1 on ring A (fd %d)\n", nfd);

    errno =3D 0;
    int l2_pre =3D create_struct_ops_link(map2);
    printf("[*] link M2 while ring A busy: %d (%s)\n", l2_pre, strerror(err=
no));
    if (l2_pre >=3D 0) close(l2_pre);

    /* kill ring A; its ctx is freed asynchronously */
    close(nfd);
    usleep(50000);

    /* ring B takes the same fd number */
    int rb =3D make_ring();
    if (rb < 0) { perror("io_uring_setup B"); return 1; }
    if (dup2(rb, nfd) !=3D nfd) { perror("dup2 B"); return 1; }
    close(rb);

    /* retry until ring A's io_unregister_bpf_ops() has cleared ops->priv *=
/
    int l2 =3D retry_link(map1, 5000);
    if (l2 < 0) {
        fprintf(stderr, "link L2 on ring B failed: %s\n", strerror(errno));
        return 1;
    }
    printf("[+] L2 installed map1 on ring B (fd %d reused)\n", nfd);

    errno =3D 0;
    int m2_busy =3D create_struct_ops_link(map2);
    printf("[*] link M2 while ring B busy: %d (%s)\n", m2_busy,
strerror(errno));
    int busy_ok =3D (m2_busy < 0 && errno =3D=3D EBUSY);

    /* the bug: L1 does not own ring B, but .unreg ignores its link argumen=
t */
    close(l1);
    printf("[*] closed old link L1\n");

    int m2_after =3D retry_link(map2, 3000);
    if (m2_after >=3D 0) {
        printf("[+] link M2 after closing L1: success (fd=3D%d)\n", m2_afte=
r);
    } else {
        printf("[-] link M2 after closing L1: %s\n", strerror(errno));
    }

    printf("\n=3D=3D=3D=3D=3D RESULT =3D=3D=3D=3D=3D\n");
    if (busy_ok && m2_after >=3D 0) {
        printf("VULNERABLE: closing stale link L1 ejected ring B (map1
registration "
               "made by L2); ring B was free for map2 afterwards.\n");
    } else if (busy_ok && m2_after < 0) {
        printf("NOT VULNERABLE: closing stale link L1 did not eject ring B;=
 "
               "link_create(M2) correctly stayed -EBUSY.\n");
    } else {
        printf("INCONCLUSIVE (busy_ok=3D%d, m2_after=3D%d).\n", busy_ok, m2=
_after);
    }

    if (m2_after >=3D 0) close(m2_after);
    close(l2);
    close(map1);
    close(map2);
    close(prog1);
    close(prog2);
    close(btf_fd);
    close(nfd);
    return 0;
}

On Thu, Dec 10, 2026 at 2:20=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/9/26 11:47 AM, Phong For Work wrote:
> > Hi,
> >
> > bpf_io_unreg() ignores its @link argument and ejects whatever ops->priv
> > points at.  For a BPF_F_LINK struct_ops map the map value stores a nume=
ric
> > ring_fd, resolved with fget() on every .reg.  A caller can therefore:
> >
> >   1. create ring A, put its fd number N into the map value, create link=
 L1
> >      -> ring A installed;
> >   2. close ring A and let io_unregister_bpf_ops() clear ops->priv;
> >   3. reuse fd number N for ring B and create link L2 -> ring B installe=
d
> >      (the same map is still READY);
> >   4. close L1.  bpf_io_unreg() runs with link =3D=3D L1 but reads
> >      ops->priv =3D=3D ring B and ejects ring B's registration.
> >
> > The old link must not tear down a registration it never made.  I have a
> > standalone reproducer (raw bpf()/io_uring syscalls, no libbpf) that
> > demonstrates this on 7.3.8 (run in a KASAN lab).  The affected code is =
identical
> > on current master (b83b037f934e), which only adds the later .validate h=
unk.
> >
> > Observed output on 7.3.8:
> >
> >   [+] L1 installed map1 on ring A (fd 200)
> >   [*] link M2 while ring A busy: -EBUSY
> >   [+] L2 installed map1 on ring B (fd 200 reused)
> >   [*] link M2 while ring B busy: -EBUSY
> >   [*] closed old link L1
> >   [+] link M2 after closing L1: success
> >
> > A possible fix is to remember the installing link in io_ring_ctx and ma=
ke
> > bpf_io_unreg() return early when it does not match; non-link registrati=
ons
> > (.reg(kdata, NULL)) keep working because both sides are NULL, and ring
> > teardown still ejects unconditionally via io_unregister_bpf_ops().  Pat=
ch
> > and reproducer are attached; the patch is RFC/untested-build, the
> > reproducer is tested.
> >
> > Requires CAP_BPF + CAP_PERFMON (struct_ops prog load and struct_ops map
> > creation).  Not a memory-safety issue; impact is a silently disabled BP=
F
> > loop registration on the newer ring.
> >
> > Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration"=
)
>
> Looks like a bug, can you try the below? Caveat - I did not open your
> binary attachment, always send plain text attachments.
>
>
> diff --git i/io_uring/bpf-ops.c w/io_uring/bpf-ops.c
> index dfa93144b090..419a515a3a0d 100644
> --- i/io_uring/bpf-ops.c
> +++ w/io_uring/bpf-ops.c
> @@ -180,7 +180,8 @@ static int bpf_io_init_member(const struct btf_type *=
t,
>         return 0;
>  }
>
> -static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_o=
ps *ops)
> +static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_o=
ps *ops,
> +                         struct bpf_link *link)
>  {
>         if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
>                 return -EOPNOTSUPP;
> @@ -195,6 +196,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, st=
ruct io_uring_bpf_ops *ops)
>                 return -EINVAL;
>
>         ops->priv =3D ctx;
> +       ops->link =3D link;
>         ctx->bpf_ops =3D ops;
>         ctx->loop_step =3D ops->loop_step;
>         return 0;
> @@ -214,7 +216,7 @@ static int bpf_io_reg(void *kdata, struct bpf_link *l=
ink)
>
>         scoped_guard(mutex, &io_bpf_ctrl_mutex) {
>                 guard(mutex)(&ctx->uring_lock);
> -               ret =3D io_install_bpf(ctx, ops);
> +               ret =3D io_install_bpf(ctx, ops, link);
>         }
>
>         fput(file);
> @@ -231,6 +233,7 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
>                 return;
>
>         ops->priv =3D NULL;
> +       ops->link =3D NULL;
>         ctx->bpf_ops =3D NULL;
>         ctx->loop_step =3D NULL;
>  }
> @@ -241,6 +244,8 @@ static void bpf_io_unreg(void *kdata, struct bpf_link=
 *link)
>         struct io_ring_ctx *ctx;
>
>         guard(mutex)(&io_bpf_ctrl_mutex);
> +       if (ops->link !=3D link)
> +               return;
>         ctx =3D ops->priv;
>         if (ctx) {
>                 guard(mutex)(&ctx->uring_lock);
> diff --git i/io_uring/bpf-ops.h w/io_uring/bpf-ops.h
> index 0b6d7894915e..0e27927ac860 100644
> --- i/io_uring/bpf-ops.h
> +++ w/io_uring/bpf-ops.h
> @@ -10,11 +10,15 @@ enum {
>         IOU_REGION_SQ,
>  };
>
> +struct bpf_link;
> +
>  struct io_uring_bpf_ops {
>         int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
>
>         __u32 ring_fd;
>         void *priv;
> +       /* link that made the registration in ->priv, NULL if not link ba=
sed */
> +       struct bpf_link *link;
>  };
>
>  #ifdef CONFIG_IO_URING_BPF_OPS
>
> --
> Jens Axboe
