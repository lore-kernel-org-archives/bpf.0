Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068945;
	b=JPCMQJhyqDqVt2KG0VEwyW7E7bPBR5AJOemgLFhfYrXLWMYTuH0JWIXLj5ntupZA4oXa
	 HiEK5396i0AJX/AhvMsqOCMQHXaml0Iw4jJ+OklIXjC19rGUGZMuq8KWy4yKaKlpyHrE+
	 koxpDpqSJnqiOVWMDDaY6fuFFK1tGB5etd/1kRAGlajoxGC7+AZ88oj2eHIiGntFDDa3u
	 KXRH0ZxLAkuYrYeXb2MgpMcLGraPwTcRzBbBwtLVY4CH7adu9T/S7vvq9UO+gHx0mw7kK
	 VUVbRoHi9cxQE71uPor39vIFqY+LfMUp3UTy1SN2YC1mywfTcPDiF1zQUfM7/f7pt1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
	b=u3D8B1ZdTbC3bY6qPJMA81ANsXeXFJhbMdOSSJ9noDEw7/HN0mN8mFU/mhpay80LgKyY
	 7DeMEIlVxigiSAs94rI0elpAw3f1PwASAUz+bLoFCn03tdCpMIL8oSubAJLnsXz0ccAZ3
	 93CvFq8d6DznU0NWqX4Dxx/hVtwZhSYlpygqhMUnoTFBkyrvSfuP4VRgB7cw9kFE7DZmO
	 oS/e0Bs30NLWSkpqi/x8ISy3pKHo9KjxLzFGz1u7Y9HHecP105AadE3yx8tneqoRsZgMe
	 Sc4OkefZHPAB+2Mw3DYmvQitHXVUkBObH6CRzjOFCTQVyaxjVcHwQx2u6XL736fbOeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDkLdq5J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA20606A31A
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDkLdq5J
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso12206542d50.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068944; cv=none;
        d=google.com; s=arc-20260327;
        b=D8HqzFlFanJtiJy5T8oGER28ZTxWRfqj5Duaz3WgC468Jox+1ozaFNeXqbZnxr54B2
         j0KqXLBHOZiMzRIMvK7yPVy+uXrN4EOiVD2ZXUpdVrhqE8oYQvTt+IdrwoQ+y91BTPLf
         tRvZ9pRiTXigmxfWuR1Hr6l5LJJhpb0KPrbIzQeLVRqYB36GStcmMmQowiCIyILvKxFw
         YrPNnjImvY/utp2m8VXBa2cw6rw5w7us76vVA/+TKYvgVaaV3ZUYc+jc+PpqHqXwSm4m
         nffTIsVgccWs7rbH/TlHC3c6/3cmGxw9h7LJdo0BnStywKIK0RTNKFPyvIyTMaFhlG1w
         4EKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=U+2LcxeJdfbOdeBXQ036DlRV7cnrFqoh5ZQJjwmIKimHUGHvT7ISEByJzwaUCKhcKG
         4RIpA2dz/DyzbU2PN5ogzMidWsAxjwwFXkSH0HaYyrkXnl0dWoldLs+YrcZXtU7cbhyp
         c4qYCpMRYxlV+I99FD8s6xvCKEwe/UxnkgUVbUMTt9VYNJRTeOUGJ7Owqp15+cE2eNG1
         pAYfMdC3DfGjBKKZJrrHXalRC4Lc/hjSzT1aRF8wqJOGzrvtZT9Bkjg/dM1QWkjVKSjO
         agwShu4/TpVWTsHrJyaazk49Xl0Wx5Spo2u4RRwYrRflQ3UaVyb9IvE3lzYI/PKazYuH
         WskA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068944; x=1796673744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
        b=VDkLdq5JDfVHUCKSgzHUF71h8re6BHMXUHqKdh5ugfmxz4BFwSgPgR83JXGptd8ATd
         VQAu6NaDwXg4bFAg5dxYI19o3fkSMRE8hjbFcwj/2WWbSsl2tw/injp7v0aysuvzBOCi
         1w9u5gF/5GAXA3K0/CalD9KyilaSJulnllUil7SuPqlYfYlhpcfCt1R5v7Vl6yy7LCC7
         biYBKKtLKR6HYoS10nacYVvupln8Al4NLNdDm+3Hbd0CrjvO9WxTNy1Hyzpr9FsO3GkB
         E3Z8Tisxtu6duKy0GcqJ2YuMiOOlxiIlDzbYWLE/GgR4kwi04EVMhZ6LP4al+HtTo2V3
         6W2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068944; x=1796673744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpEF2aOo56J9angaFq3S8E+7ce+JVdFqDaQxQTUrdIA=;
        b=IzoBxEq90QJPGEEy1BB7xbIZYw+w5NGh12B204Q6VtVAFFhgiJFOlxZYZRIEbO56BJ
         gsRYl/kkTOuV6T6oEWC2FjLYzSbbMXJ8idgrgJwcuja4WtOwZPEIVifBDcsiGGXW8p0e
         JtUqCbByOLsZra/PB0wTqs/jlebPhYrhU7yrT1DUMbw66i0Mz1rxhJeyuW7e9XXEE+t0
         LHQgO+Gv1rSFsUAiDkj/bto33oJYV7yioZyGneGqYQWJoRj6YW9qBKKJ7lURUZN08DcT
         vdNWIH166Z4vSGsuinT8It1GemaxpKmJI0hAAIed0EjBqdiy1pyzwP0SpYcAxrr+r/Kc
         QBEw==
X-Gm-Message-State: APuU4Z8UBvFAnGgxs3YLXGTiqhAeDmLstYZpQhjW9CWn+RQAuXVTfpjl
	Z0gAKUct0iK5uO3PLINEu8TLxPlCKXILmBAgBn3fr7yKvGeMlwZdeTxRxLBSJy+t3wQKJE5umRN
	aF7RXG0txB0SzW5xdwRgfqELDecCxbNAc8tW/
X-Gm-Gg: AZFdTZdpHEsfNQi7ApNPL8fM/IzXzDELtB1jSL6mIM+rwhG6Q5XiFltVf4RVIrGLdhW
	l74Xfx0p42W9TVI3QQq63cdoXtMTX07wc0lHUd0kd9Py1QMg21O83i7uOwu9Puq8QrwsATYEmSi
	enJrN1TKYK2NHqEEHXXCysajkpINzWa8M4HE370fPihzFsmtNXMVptfSujTTo+wOIn4kwEM4GQp
	WHjzzVkNBmDQX7JMwNt+026LesfX22IssLlJXWDaXD7BPKF+3Dlhwo4TmHJ/gUAIcRSfAowC7tG
	6LAiex9TgSso/IqDHUtLo093L66Z8tlDY5upXqajkdnR1zk0uEA4knzk8K8kF1lMlGKI9MzGV5v
	OfnZVsQQ8xZ9THaZWer0nPZAlBFpkbf0opad0pbVPuOLyhE7gp1NATKDR+Nhv9Dd/kr8=
X-Received: by 2002:a05:690e:4384:b0:67c:11a9:bbe1 with SMTP id
 956f58d0204a3-67df449947emr10145544d50.105.1796068943901; Mon, 30 Nov 2026
 12:02:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
 <20261130180425.150703-2-a.s.protopopov@gmail.com> <sashiko-outbox-241770@kernel.org>
In-Reply-To: <sashiko-outbox-241770@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:02:11 +0100
X-Gm-Features: Aa3M54qAsBV5EV3y4iv8-kEIY80N5hyJhq567GsGimHAlD9ohuLp_uHIzSFO_gc
Message-ID: <CAGn_itw9PE1jSH4jLbwjbsE7k1xhYa9WrT28yTZ49iXO5+=R1A@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 1/5] resolve_btfids: Do not count errors
 translated to NULL
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] resolve_btfids: transfer() drops errors returned via IS_ERR()
>   and PTR_ERR()
> --
>
> commit e1c82f8bb3175c33c159c6be7643d5ac46f3da7d
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> resolve_btfids: Do not count errors translated to NULL
>
> This commit decodes 64-bit immediate comparisons on x86-64 and arm64 so
> the fmodret scanner can ignore error values in a register tested by
> IS_ERR(), while still tracking -EINPROGRESS across the whole function.
>
> > diff --git a/tools/bpf/resolve_btfids/text_flow.c b/tools/bpf/resolve_b=
tfids/text_flow.c
> > index d7d3f9d1c6c1a..44e772e2deb26 100644
> > --- a/tools/bpf/resolve_btfids/text_flow.c
> > +++ b/tools/bpf/resolve_btfids/text_flow.c
> [ ... ]
> > @@ -156,6 +158,12 @@ static struct text_facts transfer(const struct tex=
t_flow *flow, u32 i)
> >               if (insn->kind =3D=3D TEXT_SELECT)
> >                       copy(&in, &out, insn->dst, insn->src2, cast);
> >               break;
> > +     case TEXT_CMP_IMM:
> > +             /* IS_ERR(src) ? NULL : src. Count no error which the fun=
ction tests itself */
> > +             if (!insn->is32 &&
> > +                 (insn->imm =3D=3D -(u64)MAX_ERRNO || insn->imm =3D=3D=
 -(u64)MAX_ERRNO - 1))
> > +                     kill(&in, BIT(insn->src));
> > +             break;
> >       }
> >       return in;
> >  }
>
> [Severity: Medium]
> Does killing insn->src on every 64-bit -MAX_ERRNO comparison also drop
> errors that the function actually returns when the error branch returns
> PTR_ERR(src) instead of NULL?
>
> tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c:bpf_testmod_r=
etval_err_ptr() {
>         int *slot =3D bpf_testmod_retval_slot(buf, idx);
>
>         if (IS_ERR(slot))
>                 return PTR_ERR(slot);
>         *slot =3D 1;
>         return 0;
> }
>
> When built with Clang, the inlined ternary in bpf_testmod_retval_slot()
> (idx > 8 ? ERR_PTR(-EFAULT) : &buf[idx]) is lowered to a 64-bit
> conditional select into slot, followed by a 64-bit compare against -4096
> for IS_ERR(slot). Killing insn->src at TEXT_CMP_IMM drops -EFAULT (-14)
> from bpf_testmod_retval_err_ptr's tag, causing the fmodret_retval
> selftest to fail.

Looks like false, until robot can demo how to actually fail the selftests..=
.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130180425.15=
0703-1-a.s.protopopov@gmail.com?part=3D1
