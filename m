Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075714;
	b=tzLgYJFGJndCoqLdlPAIH1bECSkWgJb03rVc9b76mM2dOhF906qkjcHvT8414v4DzKnF
	 HVSytJo5BBGqmG4Sc5HJBlKY1tKgwIaTRvX3CYRcP9zjZ1TQgoW+IWv9hUYDMWHUo312k
	 Wc60KuOXgcdyMfZhavNh6+KO25o0doOMOicJTGBHQZ0owKtrLMaFAL2LozawX3KLuAwPr
	 pYB4iIpFMQUTsBlQOjbFMW0cZxvC42uJJwdUhujGHBw6zr11BYq9z+JiikTBHNQdNQjCL
	 vpZbBnU2Gqut5PnK4zod5ckw2WSwDraLOO0ZGJnFUs9+f/CG59NgiUx69wBj6QHLThA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
	b=izcrmvCrYgS7JUQOeXA2oEh+0sqID7fctHNIG9rDZUmtFantrrUHFax3jXDswnniG1bA
	 t6CFoICxgnnloGYcD/8yJvDfBXd62OXB8elLBAjIjka/FsygsOzUTGvK9/0eCcbUcEpe1
	 ewVkdcc7VkbmcgLONVn525ru8VumbEILHE8vxL1n7iL3uGcx9mD40a53u+cX9pKy2oP27
	 Dqu3KL4odl5P5x77eWAuYX2pzua9+O98xtZHAYSAmXb7TSDBvd/IOWN4vuzKbr78rJ1VL
	 FipFfUaEXtn94sTLalIUd1LeT8AMG16hZA1nUs7157zKPGn08f2ys30aRg2vjvY6tNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h1/qFG6b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A518F606A32D
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 21:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A518F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1/qFG6b
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b945cc4a6so2467922eaf.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 13:55:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796075712; cv=none;
        d=google.com; s=arc-20260327;
        b=KahDtRELNgZU7CYN9tebYVrXUH9zfulaigxIyM4KeJwGLJjgs/EW7qrze56PiP+y+a
         12UqpUQ9rz2w1Wya3EaYOKj7ZKZcw2Iw3EL0ffn2uEcb88ru7igP9hwcOoga/O35mP5k
         RE7uhTSWCD8oDJYR+aTDIQB3wCXwDzJta9K11BM+FqJ4irZt/6VSEl/uMULwi4g2mSE2
         nPm4b8IKsVs9KArQMbSmqncpRFgjNJXNI0WGiyflbIPQMIinPtoeWxoSlpgvtBOX9/Yt
         gCmj5+fjk6aaFOdsBuzy0IsiglRUSLJ/grzUN7UG7iI8ofL/xpyH9FGzb6f43FoELQet
         i/nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        fh=g6FXUW5yYl3VjGNULb6WW2rnB0AZiF0OJxo4sCsAd0o=;
        b=Ir7nNV9gjTKrgHEBUTGpfGTOzQnXFlsYY2PS2KB76VGhsCZoerCQcah5oFaPtbaWwG
         hWxzH6ooVJx5fJ1tWEZ/ljFQ+GdbKn6Bhe0YZyaQACGZBpCGnrtm4mEk2f0vAZ/wzUA2
         SRSWW4qqxggpMbmAYj9PmQpIGCXcN7hnrxHS7nL0cnO9vwTZrO6UsQ61TtSr/qjmA0/F
         26hr36Up6uLVmf+ZICH4N/IBwXXs3PoXFVaaZkM+GIzFGITINro2pLEFvIZRtgR9dMa6
         a8h4RWnaS/fINK3PppMIzXkxc2+I4H1rS7fR7v/hWKMoAN4gVEEDDMHtoPMoU19+5Wji
         CzYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075712; x=1796680512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        b=h1/qFG6bhScv8eza5Hty4qjj6Nmn0GE8KhxxGPYj8P0r47b2q7HC+OWqHhX8yvr3jQ
         sQDShMM2qQfUVA2eLGZChpl4LG0ijJLnVYlaTBt/iFPq3vJwVqF6KRTpv1sZIuiAPRw5
         XWNm99mBaNp9oGZGicyZyPMLgveigAa3g6KdTy2N2AmWEK8Kdi7a6x2TMSh70us+t+Yu
         RAi4T8fW9Oln6659nODlkjA25S5+93hJI9lHdTlt9AInACxUmb5Vsin5ggrU3NDqe/IC
         xzI8KvTVFrHn/MGAU+lwrvYNdLxrHM5xXu9/Zu0xIxAK56zDABfvN3cQ2F4hO/DbRMsp
         xFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075712; x=1796680512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7H1l9Ur9yb8FbfwAisAFiJPTTvDUV5it0YPsRHJlvFs=;
        b=t50iLcMJkxdIqXsPjwlrUmxSyPTufI2S+39+N9RZDwRumh1VfCap58rw+mYraps2bC
         E0Dofa6JUlVFkxBvHPPrfRlQ5G3QFGqUNjWW5faRs4+idmu7ipMwOeqwx0OboNgbRK/A
         aO8YI2AoJdfEpUQ7NbPsX/FAC5KnmDTBCcVu5hmgUuTlnLHi05FLfgd7ipLiuRPGk/mO
         LyyC5Ry/CbvuZWKjexFPvOy9u4jD18wL2J77mKdshEpJSoVIgSMtzE5VyzPOOgeKKU7u
         IaV7q07nOFLjOsgexpH9ZP98aisf3XstDCHs8gfFsUF6+iUWDGpo6sc60FClgji3WXzf
         2J+A==
X-Forwarded-Encrypted: i=1; AL+hErHOxAHLeyrjIScoXy+4zCT6FIQqz3bKBUUDFVeEkpZ35AeAp0q95DbFiw4paQm4ajqvMR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rDAg1zMQy0O0+eaZiWnA9vvIkvqjPcETv1NjefaK8KTxHbfhw
	2ShPFsOI2Ue8IlZkr2zRzFa6T6N+4vNsPK3cnPGziInSAgupz+5xjf0VXSAmhNMhcIDPYuqmZnN
	uG7oWPQ+2lpwI6cu6WixLq3A0/Aq2pSE=
X-Gm-Gg: AZFdTZeY3emO1J1QUzvJvuvUlE7X1xn5TwNA7FjYtpIejnFdW/Av/mvJoXRToZ9f4cP
	HAg06pqp0uUeOB9CgY24h5k+q9NfY/5c3DYgQQ6ru/l2CrgXBly6Zv11C0yoMdbFjamC3OvEjdP
	ciV9O4jfKeC/QI5LepVLdLpvdDd2/jzQ5AkJ99eLPI0+TdOO6CoZU9Yj30J2zCrlNc4RC+7yZmy
	kx+eMxuCWWtFhurKsIAIMM2H5cUxV4sgLXD44R9Agcmre2j5beYt1IBK5W7Ec9JfLqEpHVzqOWL
	4M8R1ni8CSakUVRTKgZIdKjzDQ70pQeyi9hsWJSZtdEqSi2F0CGFQ2Y5urtDc8QFFL8dBL5T+QL
	cmYtUb2KD/VOOmWDYrwUDgI8k44BZl5YvnS6/RddKbIVZVb8eB4jl9BugX2BPpuFOVFZCsIvsOT
	JoToBUmTS9epIuIeI+qvzwXy0NpSm3Cs0XKJ+45EOW9dWBUlWZ3Ay2
X-Received: by 2002:a05:6820:1c81:b0:71a:df0d:ea2b with SMTP id
 006d021491bc7-71b395fe3b0mr28792152eaf.83.1796075712562; Mon, 30 Nov 2026
 13:55:12 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116154852.7765-1-obabitemitope765@gmail.com> <20261130160839.7a07359f@gandalf.local.home>
In-Reply-To: <20261130160839.7a07359f@gandalf.local.home>
From: Temitope Obabi <obabitemitope765@gmail.com>
Date: Mon, 30 Nov 2026 23:55:00 +0200
X-Gm-Features: Aa3M54qSMzklHdh-B8G6lx6S3fx3Ur73b7FTfY2wqkNwzY9cJIy0xRRrTJXzqXI
Message-ID: <CALUk5xaJbyEup2WU00NhK+JNLUOUaDCrymdo_z_75QFha+vNeQ@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Remove unused cachefiles_prep_read tracepoint
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, dhowells@redhat.com, 
	brauner@kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steve,

Yes. Commit c990057233d1 removed the call to
trace_cachefiles_prep_read() from the read path, and git grep shows
nothing else calls it now. That is why I used that commit in the Fixes
tag.

Thank you for the review.

Best regards,
Temitope

On Mon, Nov 30, 2026 at 11:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 16 Nov 2026 17:48:52 +0200
> Temitope obabi <obabitemitope765@gmail.com> wrote:
>
> > Nothing calls trace_cachefiles_prep_read(), so the tracepoint is
> > unused. Remove it, along with the cachefiles_prepare_read_trace enum
> > and its name table, and the entry in the BPF raw tracepoint null-args
> > table, which exist only for this tracepoint.
> >
> > Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map =
for most use cases")
>
> So the above commit removed the use cases of this code?
>
> If it's not used then it should be removed.
>
> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
>
> -- Steve
>
>
> > Signed-off-by: Temitope obabi <obabitemitope765@gmail.com>
> > ---
> >  include/trace/events/cachefiles.h | 64 -------------------------------
> >  kernel/bpf/btf.c                  |  1 -
> >  2 files changed, 65 deletions(-)
> >
> > diff --git a/include/trace/events/cachefiles.h b/include/trace/events/c=
achefiles.h
> > index a19233e8ae78..8380a4156c4e 100644
> > --- a/include/trace/events/cachefiles.h
> > +++ b/include/trace/events/cachefiles.h
> > @@ -72,17 +72,6 @@ enum cachefiles_trunc_trace {
> >       cachefiles_trunc_zap,
> >  };
> >
> > -enum cachefiles_prepare_read_trace {
> > -     cachefiles_trace_read_after_eof,
> > -     cachefiles_trace_read_found_hole,
> > -     cachefiles_trace_read_found_part,
> > -     cachefiles_trace_read_have_data,
> > -     cachefiles_trace_read_no_data,
> > -     cachefiles_trace_read_no_file,
> > -     cachefiles_trace_read_seek_error,
> > -     cachefiles_trace_read_seek_nxio,
> > -};
> > -
> >  enum cachefiles_error_trace {
> >       cachefiles_trace_alignment_error,
> >       cachefiles_trace_create_nospace,
> > @@ -163,16 +152,6 @@ enum cachefiles_error_trace {
> >       EM(cachefiles_trunc_shrink,             "SHRINK")               \
> >       E_(cachefiles_trunc_zap,                "ZAP   ")
> >
> > -#define cachefiles_prepare_read_traces                                =
       \
> > -     EM(cachefiles_trace_read_after_eof,     "after-eof ")           \
> > -     EM(cachefiles_trace_read_found_hole,    "found-hole")           \
> > -     EM(cachefiles_trace_read_found_part,    "found-part")           \
> > -     EM(cachefiles_trace_read_have_data,     "have-data ")           \
> > -     EM(cachefiles_trace_read_no_data,       "no-data   ")           \
> > -     EM(cachefiles_trace_read_no_file,       "no-file   ")           \
> > -     EM(cachefiles_trace_read_seek_error,    "seek-error")           \
> > -     E_(cachefiles_trace_read_seek_nxio,     "seek-enxio")
> > -
> >  #define cachefiles_error_traces                                       =
       \
> >       EM(cachefiles_trace_alignment_error,    "align")                \
> >       EM(cachefiles_trace_create_nospace,     "create-nospace")       \
> > @@ -210,7 +189,6 @@ cachefiles_obj_kill_traces;
> >  cachefiles_obj_ref_traces;
> >  cachefiles_coherency_traces;
> >  cachefiles_trunc_traces;
> > -cachefiles_prepare_read_traces;
> >  cachefiles_error_traces;
> >
> >  /*
> > @@ -468,48 +446,6 @@ TRACE_EVENT(cachefiles_vol_coherency,
> >                     __entry->ino)
> >           );
> >
> > -TRACE_EVENT(cachefiles_prep_read,
> > -         TP_PROTO(struct cachefiles_object *obj,
> > -                  uoff_t start,
> > -                  size_t len,
> > -                  unsigned short flags,
> > -                  enum netfs_io_source source,
> > -                  enum cachefiles_prepare_read_trace why,
> > -                  ino_t cache_inode, ino_t netfs_inode),
> > -
> > -         TP_ARGS(obj, start, len, flags, source, why, cache_inode, net=
fs_inode),
> > -
> > -         TP_STRUCT__entry(
> > -                 __field(unsigned int,               obj)
> > -                 __field(unsigned short,             flags)
> > -                 __field(enum netfs_io_source,       source)
> > -                 __field(enum cachefiles_prepare_read_trace, why)
> > -                 __field(size_t,                     len)
> > -                 __field(uoff_t,                     start)
> > -                 __field(unsigned int,               netfs_inode)
> > -                 __field(unsigned int,               cache_inode)
> > -                          ),
> > -
> > -         TP_fast_assign(
> > -                 __entry->obj        =3D obj ? obj->debug_id : 0;
> > -                 __entry->flags      =3D flags;
> > -                 __entry->source     =3D source;
> > -                 __entry->why        =3D why;
> > -                 __entry->len        =3D len;
> > -                 __entry->start      =3D start;
> > -                 __entry->netfs_inode =3D netfs_inode;
> > -                 __entry->cache_inode =3D cache_inode;
> > -                        ),
> > -
> > -         TP_printk("o=3D%08x %s %s f=3D%02x s=3D%llx %zx ni=3D%x B=3D%=
x",
> > -                   __entry->obj,
> > -                   __print_symbolic(__entry->source, netfs_sreq_source=
s),
> > -                   __print_symbolic(__entry->why, cachefiles_prepare_r=
ead_traces),
> > -                   __entry->flags,
> > -                   __entry->start, __entry->len,
> > -                   __entry->netfs_inode, __entry->cache_inode)
> > -         );
> > -
> >  TRACE_EVENT(cachefiles_read,
> >           TP_PROTO(struct cachefiles_object *obj,
> >                    struct inode *backer,
> > diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> > index 538129ed2418..c6403edf97a4 100644
> > --- a/kernel/bpf/btf.c
> > +++ b/kernel/bpf/btf.c
> > @@ -7264,7 +7264,6 @@ static const struct bpf_raw_tp_null_args raw_tp_n=
ull_args[] =3D {
> >       { "cachefiles_lookup", 0x1 | 0x200 },
> >       { "cachefiles_unlink", 0x1 },
> >       { "cachefiles_rename", 0x1 },
> > -     { "cachefiles_prep_read", 0x1 },
> >       { "cachefiles_mark_active", 0x1 },
> >       { "cachefiles_mark_failed", 0x1 },
> >       { "cachefiles_mark_inactive", 0x1 },
>
